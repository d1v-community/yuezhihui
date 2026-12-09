import { useEffect, useRef, useState } from "react";
import { ClientOnly } from "~/components/ClientOnly";
import type { LoaderFunctionArgs } from "@remix-run/node";
import { redirect } from "@remix-run/node";
import { BrandMark } from "~/components/BrandMark";
import { LandingFooter } from "~/components/landing/LandingFooter";
import { LandingHeader } from "~/components/landing/LandingHeader";
import { useT } from "~/i18n/I18nProvider";
import { getUserFromRequest } from "~/utils/auth.server";

const APP_H5_PATH = "/app";
const CODE_PAD_KEYS = ["1", "2", "3", "4", "5", "6", "7", "8", "9"];
const CODE_LENGTH = 6;
const RESEND_COOLDOWN_SECONDS = 60;

export async function loader({ request }: LoaderFunctionArgs) {
  const user = await getUserFromRequest(request);
  if (user) {
    return redirect(APP_H5_PATH);
  }
  return null;
}

export default function Login() {
  const t = useT();
  const [step, setStep] = useState<"email" | "code">("email");
  const [email, setEmail] = useState("");
  const [code, setCode] = useState("");
  const [loading, setLoading] = useState(false);
  // Brief "welcome" beat between a successful verification and the redirect.
  const [verified, setVerified] = useState(false);
  const [shaking, setShaking] = useState(false);
  const [error, setError] = useState("");
  const [devCode, setDevCode] = useState<string | null>(null);
  const [info, setInfo] = useState("");
  const codeSectionRef = useRef<HTMLDivElement | null>(null);
  const codeInputRef = useRef<HTMLInputElement | null>(null);
  const [codeFocused, setCodeFocused] = useState(false);
  const [resendIn, setResendIn] = useState(0);

  // Client-side guard: if token exists and is valid, redirect
  useEffect(() => {
    try {
      const token = localStorage.getItem("auth-token");
      if (!token) return;
      fetch("/api/auth/me")
        .then((r) => r.json())
        .then((d) => {
          if (d?.authenticated) {
            window.location.assign(APP_H5_PATH);
          }
        })
        .catch(() => {
          // noop: 静默处理网络错误
        });
    } catch {
      // noop: 静默处理初始化错误
    }
  }, []);

  useEffect(() => {
    if (step !== "code") return;
    codeSectionRef.current?.scrollIntoView({ behavior: "smooth", block: "center" });
    codeInputRef.current?.focus({ preventScroll: true });
  }, [step]);

  useEffect(() => {
    if (resendIn <= 0) return;
    const timer = window.setTimeout(() => setResendIn((s) => s - 1), 1000);
    return () => window.clearTimeout(timer);
  }, [resendIn]);

  const handleSendCode = async (e: React.FormEvent) => {
    e.preventDefault();
    setError("");
    setLoading(true);

    try {
      const response = await fetch("/api/auth/send-code", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email }),
      });

      const data = await response.json();

      if (!data.success) {
        throw new Error(data.error || t("login.error.sendFailed"));
      }

      // Show development code or success info
      if (data.dev && data.code) {
        setDevCode(String(data.code));
        setInfo(t("login.info.devCodeShown"));
      } else {
        setDevCode(null);
        setInfo(t("login.info.codeSent"));
      }

      setStep("code");
      setResendIn(RESEND_COOLDOWN_SECONDS);
    } catch (err) {
      setError(err instanceof Error ? err.message : t("login.error.sendFailed"));
    } finally {
      setLoading(false);
    }
  };

  const handleVerifyCode = async (e: React.FormEvent) => {
    e.preventDefault();
    await submitVerifyCode();
  };

  const submitVerifyCode = async () => {
    setError("");
    setLoading(true);

    try {
      const response = await fetch("/api/auth/verify-login", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email, code }),
      });

      const data = await response.json();

      if (!data.success) {
        throw new Error(data.error || t("login.error.invalidCode"));
      }

      localStorage.setItem("auth-token", data.token);

      // Attempt to request Storage Access for third-party iframes (Safari/Chrome SAA)
      try {
        if (typeof document.hasStorageAccess === "function") {
          const hasAccess = await document.hasStorageAccess();
          if (!hasAccess && typeof document.requestStorageAccess === "function") {
            await document.requestStorageAccess();
          }
        }
      } catch {
        // ignore SAA failures
      }

      // Sync server cookie from Authorization if cookies were previously blocked
      try {
        await fetch("/api/auth/sync-cookie", { method: "POST" });
      } catch {
        // noop: 静默处理同步 cookie 失败
      }

      setVerified(true);
      const reduceMotion = window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
      await new Promise((resolve) => window.setTimeout(resolve, reduceMotion ? 0 : 720));
      window.location.assign(APP_H5_PATH);
    } catch (err) {
      setShaking(true);
      setError(err instanceof Error ? err.message : t("login.error.verifyFailed"));
    } finally {
      setLoading(false);
    }
  };

  const handleBackToEmail = () => {
    setStep("email");
    setCode("");
    setError("");
    setInfo("");
    setDevCode(null);
  };

  const handleBack = () => {
    window.history.back();
  };

  const appendCodeDigit = (digit: string) => {
    if (loading) return;
    setCode((prev) => `${prev.replace(/\D/g, "").slice(0, 6)}${digit}`.slice(0, 6));
  };

  const deleteCodeDigit = () => {
    if (loading) return;
    setCode((prev) => prev.replace(/\D/g, "").slice(0, -1));
  };

  const activeIndex = Math.min(code.length, CODE_LENGTH - 1);
  const steps = [t("login.steps.email"), t("login.steps.inbox"), t("login.steps.continue")];

  return (
    <ClientOnly>
      <div className="lp-grain flex min-h-screen flex-col bg-brand-paper text-brand-ink">
        <LandingHeader user={null} onLogout={() => undefined} />

        <main className="relative flex-1 overflow-hidden">
          <div
            className="pointer-events-none absolute inset-0 bg-[radial-gradient(48%_42%_at_12%_18%,rgba(241,221,213,0.9),transparent_70%),radial-gradient(40%_40%_at_92%_78%,rgba(213,154,145,0.22),transparent_70%)]"
            aria-hidden
          />

          <div className="relative mx-auto grid max-w-6xl gap-8 px-5 pb-16 pt-6 md:px-8 lg:min-h-[calc(100vh-8rem)] lg:grid-cols-[1.05fr_1fr] lg:items-center lg:gap-16 lg:py-16">
            {/* Left: editorial welcome */}
            <section className="lg:pe-4">
              <button
                type="button"
                onClick={handleBack}
                className="lp-enter -ms-2 inline-flex items-center gap-1.5 rounded-full px-2 py-1 text-sm text-brand-muted transition-colors hover:text-brand-wine"
                aria-label={t("login.backAria")}
              >
                <svg viewBox="0 0 16 16" className="h-4 w-4 rtl:-scale-x-100" aria-hidden>
                  <path d="M10 3.5 5.5 8l4.5 4.5" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round" />
                </svg>
                {t("login.back")}
              </button>

              <div
                className="lp-enter mt-6 flex items-center gap-3 text-xs font-medium uppercase tracking-[0.18em] text-brand-muted lg:mt-10"
                style={{ "--lp-delay": "80ms" } as React.CSSProperties}
              >
                <span className="font-display text-sm tabular-nums text-brand-wine">{step === "email" ? "01" : "02"}</span>
                <span className="h-px w-8 bg-brand-ink/20" aria-hidden />
                {t("login.hero.eyebrow")}
              </div>
              <h1
                className="lp-enter mt-5 max-w-xl text-balance font-display text-[clamp(2rem,5vw,3.75rem)] leading-[1.1] tracking-tight text-brand-ink"
                style={{ "--lp-delay": "160ms" } as React.CSSProperties}
              >
                {t("login.hero.title")}
              </h1>
              <p
                className="lp-enter mt-5 max-w-md text-base leading-relaxed text-brand-muted"
                style={{ "--lp-delay": "240ms" } as React.CSSProperties}
              >
                {t("login.subtitle")}
              </p>

              <div
                className="lp-enter mt-12 hidden items-center gap-10 lg:flex"
                style={{ "--lp-delay": "340ms" } as React.CSSProperties}
              >
                <div className="relative h-40 w-40 shrink-0">
                  <div className="absolute inset-2 rounded-full bg-[radial-gradient(circle,rgba(140,59,77,0.22),transparent_70%)] blur-xl" aria-hidden />
                  <svg viewBox="0 0 200 200" className="absolute inset-0 h-full w-full motion-safe:animate-lp-spin-slow" aria-hidden>
                    {Array.from({ length: 28 }, (_, i) => {
                      const a = (i / 28) * Math.PI * 2 - Math.PI / 2;
                      const period = i < 5;
                      return (
                        <circle
                          key={i}
                          cx={100 + Math.cos(a) * 88}
                          cy={100 + Math.sin(a) * 88}
                          r={period ? 4.2 : i === 13 ? 4.6 : 2.4}
                          fill={period ? "#8C3B4D" : i === 13 ? "#F4CE6E" : "rgba(36,28,31,0.18)"}
                        />
                      );
                    })}
                  </svg>
                  <div className={["absolute inset-0 flex items-center justify-center", verified ? "lp-pop" : ""].filter(Boolean).join(" ")}>
                    <BrandMark
                      title={t("login.logoAlt", { appName: t("app.name") })}
                      className="h-20 w-20 drop-shadow-[0_14px_24px_rgba(95,38,50,0.25)]"
                    />
                  </div>
                </div>
                <ol className="space-y-4">
                  {steps.map((label, index) => {
                    const done = (step === "code" && index === 0) || verified;
                    const current = (step === "email" && index === 0) || (step === "code" && !verified && index === 1);
                    return (
                      <li key={label} className="flex items-center gap-3 text-sm">
                        <span
                          className={[
                            "flex h-7 w-7 shrink-0 items-center justify-center rounded-full border font-display text-xs tabular-nums transition-colors duration-500",
                            done
                              ? "border-brand-wine bg-brand-wine text-white"
                              : current
                                ? "border-brand-wine text-brand-wine"
                                : "border-brand-ink/15 text-brand-muted",
                          ].join(" ")}
                        >
                          {done ? (
                            <svg viewBox="0 0 16 16" className="h-3.5 w-3.5" aria-hidden>
                              <path d="M3.5 8.5 6.5 11.5 12.5 4.5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" pathLength={1} className="lp-check" />
                            </svg>
                          ) : (
                            index + 1
                          )}
                        </span>
                        <span className={current || done ? "text-brand-ink" : "text-brand-muted"}>{label}</span>
                      </li>
                    );
                  })}
                </ol>
              </div>
            </section>

            {/* Right: the form card */}
            <section className="lp-enter" style={{ "--lp-delay": "200ms" } as React.CSSProperties}>
              <div className="relative mx-auto w-full max-w-md lg:max-w-none">
                <div className="absolute -inset-4 rounded-[2.75rem] bg-[radial-gradient(circle_at_50%_30%,rgba(140,59,77,0.14),transparent_70%)] blur-2xl" aria-hidden />
                <div className="relative rounded-[2rem] border border-brand-ink/[0.07] bg-white/85 p-6 shadow-[0_30px_80px_rgba(95,38,50,0.12)] backdrop-blur-xl sm:p-9">
                  <div className="flex items-center justify-between gap-4">
                    <div className="flex items-center gap-1.5" aria-hidden>
                      <span className="h-1 w-8 rounded-full bg-brand-wine" />
                      <span className={["h-1 w-8 rounded-full transition-colors duration-500", step === "code" ? "bg-brand-wine" : "bg-brand-ink/10"].join(" ")} />
                    </div>
                    <BrandMark title={t("login.logoAlt", { appName: t("app.name") })} className={["h-10 w-10 lg:hidden", verified ? "lp-pop" : ""].filter(Boolean).join(" ")} />
                  </div>

                  <h2 className="mt-6 font-display text-2xl tracking-tight text-brand-ink sm:text-3xl">
                    {step === "email" ? t("login.emailStep.title") : t("login.codeStep.title")}
                  </h2>

                  {error ? (
                    <div
                      role="alert"
                      className="mt-5 flex items-start gap-2.5 rounded-2xl border border-brand-wine/20 bg-brand-wine/[0.06] px-4 py-3 text-sm leading-relaxed text-brand-wine-deep"
                    >
                      <svg viewBox="0 0 16 16" className="mt-0.5 h-4 w-4 shrink-0" aria-hidden>
                        <circle cx="8" cy="8" r="6.5" fill="none" stroke="currentColor" strokeWidth="1.4" />
                        <path d="M8 4.8v3.6M8 10.9v.1" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" />
                      </svg>
                      <span>{error}</span>
                    </div>
                  ) : null}

                  {step === "email" ? (
                    <form key="email" onSubmit={handleSendCode} className="lp-enter mt-6 space-y-5">
                      <div>
                        <label htmlFor="email" className="mb-2 block text-xs font-medium uppercase tracking-[0.12em] text-brand-muted">
                          {t("login.emailLabel")}
                        </label>
                        <input
                          id="email"
                          type="email"
                          dir="ltr"
                          autoComplete="email"
                          value={email}
                          onChange={(e) => setEmail(e.target.value)}
                          required
                          placeholder={t("login.emailPlaceholder")}
                          className="h-14 w-full rounded-2xl border border-brand-ink/[0.12] bg-brand-paper/70 px-5 text-base text-brand-ink outline-none transition placeholder:text-brand-muted/60 focus:border-brand-wine/60 focus:bg-white focus:ring-4 focus:ring-brand-wine/10 rtl:text-end"
                        />
                      </div>

                      <button
                        type="submit"
                        disabled={loading}
                        className="lp-cta inline-flex h-14 w-full items-center justify-center gap-2.5 rounded-full bg-brand-wine text-sm font-medium text-white shadow-[0_14px_30px_rgba(140,59,77,0.28)] hover:bg-brand-wine-deep focus:outline-none focus-visible:ring-4 focus-visible:ring-brand-wine/25 disabled:cursor-not-allowed disabled:opacity-60"
                      >
                        {loading ? <Spinner /> : null}
                        {loading ? t("login.sending") : t("login.sendCode")}
                      </button>
                    </form>
                  ) : (
                    <form key="code" onSubmit={handleVerifyCode} className="lp-enter mt-4 space-y-6">
                      <div className="text-sm leading-relaxed text-brand-muted">
                        {t("login.codeSentTo")}
                        <div className="mt-2 flex flex-wrap items-center gap-x-3 gap-y-1">
                          <span dir="ltr" className="break-all font-medium text-brand-ink">
                            {email}
                          </span>
                          <button
                            type="button"
                            onClick={handleBackToEmail}
                            className="text-sm text-brand-wine underline decoration-brand-wine/30 underline-offset-4 transition-colors hover:decoration-brand-wine"
                          >
                            {t("login.changeEmail")}
                          </button>
                        </div>
                      </div>

                      {info ? (
                        <p role="status" className="flex items-center gap-2 text-sm text-brand-ink/80">
                          <span className="flex h-5 w-5 shrink-0 items-center justify-center rounded-full bg-brand-blush text-brand-wine">
                            <svg viewBox="0 0 16 16" className="h-3 w-3" aria-hidden>
                              <path d="M3.5 8.5 6.5 11.5 12.5 4.5" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" pathLength={1} className="lp-check" />
                            </svg>
                          </span>
                          {info}
                        </p>
                      ) : null}

                      {devCode ? (
                        <div className="rounded-2xl border border-dashed border-brand-wine/30 bg-brand-blush/40 px-4 py-3 text-sm text-brand-wine-deep">
                          <p className="text-xs font-medium uppercase tracking-[0.12em]">{t("login.devMode")}</p>
                          <p className="mt-1">
                            {t("login.devCurrentCode")}
                            <span className="font-mono font-semibold tracking-[0.2em]">{devCode}</span>
                          </p>
                        </div>
                      ) : null}

                      <div ref={codeSectionRef}>
                        <label htmlFor="code" className="mb-3 block text-xs font-medium uppercase tracking-[0.12em] text-brand-muted">
                          {t("login.codeLabel")}
                        </label>
                        <div
                          dir="ltr"
                          onAnimationEnd={() => setShaking(false)}
                          className={["relative", shaking ? "lp-shake" : ""].filter(Boolean).join(" ")}
                        >
                          <div className="flex gap-2 sm:gap-2.5" aria-hidden>
                            {Array.from({ length: CODE_LENGTH }, (_, i) => {
                              const char = code[i] ?? "";
                              const active = codeFocused && !verified && i === activeIndex && code.length < CODE_LENGTH;
                              return (
                                <div
                                  key={i}
                                  className={[
                                    "flex h-14 min-w-0 flex-1 items-center justify-center rounded-2xl border font-display text-2xl tabular-nums transition-all duration-200 sm:h-16 sm:text-[1.75rem]",
                                    verified
                                      ? "border-brand-wine bg-brand-wine text-white"
                                      : error && !char
                                        ? "border-brand-wine/30 bg-white"
                                        : active
                                          ? "border-brand-wine/70 bg-white ring-4 ring-brand-wine/10"
                                          : char
                                            ? "border-brand-ink/10 bg-brand-blush/50 text-brand-ink"
                                            : "border-brand-ink/[0.12] bg-brand-paper/70",
                                  ].join(" ")}
                                  style={verified ? { transitionDelay: `${i * 50}ms` } : undefined}
                                >
                                  {char ||
                                    (active ? <span className="h-7 w-px bg-brand-wine motion-safe:animate-pulse" /> : null)}
                                </div>
                              );
                            })}
                          </div>
                          <input
                            ref={codeInputRef}
                            id="code"
                            type="text"
                            inputMode="numeric"
                            autoComplete="one-time-code"
                            pattern="[0-9]*"
                            value={code}
                            onChange={(e) => setCode(e.target.value.replace(/\D/g, "").slice(0, 6))}
                            onFocus={() => setCodeFocused(true)}
                            onBlur={() => setCodeFocused(false)}
                            required
                            maxLength={6}
                            className="absolute inset-0 h-full w-full cursor-text bg-transparent text-transparent caret-transparent opacity-0 outline-none"
                          />
                        </div>
                        <p className="mt-3 text-xs leading-relaxed text-brand-muted">{t("login.codeHint")}</p>

                        <details className="group mt-3">
                          <summary className="inline-flex cursor-pointer list-none items-center gap-1.5 text-xs font-medium uppercase tracking-[0.12em] text-brand-muted transition-colors hover:text-brand-wine [&::-webkit-details-marker]:hidden">
                            {t("login.keypad")}
                            <svg viewBox="0 0 16 16" className="h-3 w-3 transition-transform group-open:rotate-180" aria-hidden>
                              <path d="M4 6l4 4 4-4" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round" />
                            </svg>
                          </summary>
                          <div dir="ltr" className="mt-3 grid grid-cols-3 gap-2">
                            {CODE_PAD_KEYS.map((digit) => (
                              <button key={digit} type="button" disabled={loading} onClick={() => appendCodeDigit(digit)} className={PAD_KEY}>
                                {digit}
                              </button>
                            ))}
                            <button
                              type="button"
                              disabled={loading || code.length === 0}
                              onClick={deleteCodeDigit}
                              className={`${PAD_KEY} font-sans text-sm`}
                            >
                              {t("login.keypadDelete")}
                            </button>
                            <button type="button" disabled={loading} onClick={() => appendCodeDigit("0")} className={PAD_KEY}>
                              0
                            </button>
                            <button
                              type="button"
                              disabled={loading || code.length !== 6}
                              onClick={() => void submitVerifyCode()}
                              className="h-12 rounded-xl bg-brand-wine text-sm font-medium text-white transition-colors hover:bg-brand-wine-deep disabled:cursor-not-allowed disabled:opacity-40"
                            >
                              {t("login.keypadConfirm")}
                            </button>
                          </div>
                        </details>
                      </div>

                      <button
                        type="submit"
                        disabled={loading || verified}
                        className={[
                          "lp-cta inline-flex h-14 w-full items-center justify-center gap-2.5 rounded-full text-sm font-medium text-white transition-colors duration-300 focus:outline-none focus-visible:ring-4 focus-visible:ring-brand-wine/25 disabled:cursor-not-allowed",
                          verified
                            ? "bg-brand-wine-deep"
                            : "bg-brand-wine shadow-[0_14px_30px_rgba(140,59,77,0.28)] hover:bg-brand-wine-deep disabled:opacity-60",
                        ].join(" ")}
                      >
                        {verified ? (
                          <svg viewBox="0 0 16 16" className="h-4 w-4" aria-hidden>
                            <path d="M3.5 8.5 6.5 11.5 12.5 4.5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" pathLength={1} className="lp-check" />
                          </svg>
                        ) : loading ? (
                          <Spinner />
                        ) : null}
                        {loading || verified ? t("login.verifying") : t("login.verifyAndLogin")}
                      </button>

                      <div className="text-center text-sm">
                        {resendIn > 0 ? (
                          <span className="tabular-nums text-brand-muted" aria-live="polite">
                            {t("login.resendIn", { seconds: resendIn })}
                          </span>
                        ) : (
                          <button
                            type="button"
                            onClick={handleSendCode}
                            disabled={loading}
                            className="font-medium text-brand-wine underline decoration-brand-wine/30 underline-offset-4 transition-colors hover:decoration-brand-wine disabled:opacity-50"
                          >
                            {t("login.resend")}
                          </button>
                        )}
                      </div>
                    </form>
                  )}

                  <div className="mt-8 flex items-center justify-center gap-2 border-t border-brand-ink/[0.06] pt-5 text-xs text-brand-muted">
                    <svg viewBox="0 0 16 16" className="h-3.5 w-3.5" aria-hidden>
                      <rect x="3.5" y="7" width="9" height="6.5" rx="1.6" fill="none" stroke="currentColor" strokeWidth="1.3" />
                      <path d="M5.5 7V5.2a2.5 2.5 0 0 1 5 0V7" fill="none" stroke="currentColor" strokeWidth="1.3" />
                    </svg>
                    {t("login.secureNote")}
                  </div>
                </div>
              </div>
            </section>
          </div>
        </main>

        <LandingFooter />
      </div>
    </ClientOnly>
  );
}

const PAD_KEY =
  "h-12 rounded-xl border border-brand-ink/[0.07] bg-brand-paper/80 font-display text-xl text-brand-ink transition-colors hover:bg-brand-blush/60 active:bg-brand-blush disabled:cursor-not-allowed disabled:opacity-40";

function Spinner() {
  return (
    <svg viewBox="0 0 24 24" className="h-4 w-4 motion-safe:animate-spin" aria-hidden>
      <circle cx="12" cy="12" r="9" fill="none" stroke="currentColor" strokeOpacity="0.3" strokeWidth="2.5" />
      <path d="M21 12a9 9 0 0 0-9-9" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" />
    </svg>
  );
}
