import { useEffect, useRef, useState } from "react";
import { ThemeToggleButton } from "~/components/ThemeToggleButton";
import { ClientOnly } from "~/components/ClientOnly";
import type { LoaderFunctionArgs } from "@remix-run/node";
import { redirect } from "@remix-run/node";
import { BrandMark } from "~/components/BrandMark";
import { useT } from "~/i18n/I18nProvider";
import { getUserFromRequest } from "~/utils/auth.server";

const APP_H5_PATH = "/app";
const CODE_PAD_KEYS = ["1", "2", "3", "4", "5", "6", "7", "8", "9"];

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
    codeSectionRef.current?.scrollIntoView({ behavior: "smooth", block: "start" });
  }, [step]);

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

  return (
    <ClientOnly>
      <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 dark:from-slate-950 dark:to-slate-900 flex items-start sm:items-center justify-center p-4 sm:py-8 relative">
      <ThemeToggleButton className="absolute top-4 right-4" />
      <button
        onClick={handleBack}
        className="absolute top-4 left-4 flex items-center gap-2 text-gray-600 hover:text-gray-900 dark:text-slate-300 dark:hover:text-slate-100 transition"
        aria-label={t("login.backAria")}
      >
        <svg
          className="w-5 h-5"
          fill="none"
          stroke="currentColor"
          viewBox="0 0 24 24"
          xmlns="http://www.w3.org/2000/svg"
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            strokeWidth={2}
            d="M15 19l-7-7 7-7"
          />
        </svg>
        <span className="text-sm font-medium">{t("login.back")}</span>
      </button>
      <div className="max-w-md sm:max-w-lg w-full">
        <div className="bg-white dark:bg-slate-900 rounded-2xl shadow-xl shadow-slate-900/30 border border-slate-200 dark:border-slate-800 p-6 sm:p-8">
          <div className="mb-6 text-left sm:text-center">
            <div className={["relative mb-4 h-20 w-20 sm:mx-auto", verified ? "lp-pop" : ""].filter(Boolean).join(" ")}>
              <BrandMark
                title={t("login.logoAlt", { appName: t("app.name") })}
                className="h-20 w-20 drop-shadow-[0_14px_24px_rgba(95,38,50,0.22)]"
              />
              {verified ? (
                <span className="lp-ripple absolute -bottom-1.5 -right-1.5 flex h-8 w-8 items-center justify-center rounded-full bg-emerald-500 text-white shadow-lg ring-4 ring-white dark:ring-slate-900" aria-hidden>
                  <svg viewBox="0 0 16 16" className="h-4 w-4">
                    <path d="M3.5 8.5 6.5 11.5 12.5 4.5" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" pathLength={1} className="lp-check" />
                  </svg>
                </span>
              ) : null}
            </div>
            <div className="space-y-1">
              <h1 className="text-2xl sm:text-3xl font-semibold text-gray-900 dark:text-slate-50">{t("app.name")}</h1>
              <p className="text-sm text-gray-600 dark:text-slate-400">{t("login.subtitle")}</p>
            </div>
          </div>

          {error && (
            <div className="bg-red-50 dark:bg-red-950/40 border border-red-200 dark:border-red-900 text-red-700 dark:text-red-300 px-4 py-3 rounded-lg mb-6">
              {error}
            </div>
          )}

          {step === "email" ? (
            <form onSubmit={handleSendCode} className="space-y-5">
              <div>
                <label htmlFor="email" className="block text-xs font-medium tracking-[0.08em] uppercase text-gray-700 dark:text-slate-200 mb-2">
                  {t("login.emailLabel")}
                </label>
                <input
                  id="email"
                  type="email"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                  placeholder={t("login.emailPlaceholder")}
                  className="w-full px-4 py-2.5 border border-gray-300 dark:border-slate-700 rounded-lg bg-white dark:bg-slate-900 text-gray-900 dark:text-slate-100 placeholder-gray-400 dark:placeholder-slate-500 focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition"
                />
              </div>

              <button
                type="submit"
                disabled={loading}
                className="w-full bg-blue-600 dark:bg-sky-500 text-white py-3 rounded-lg font-medium hover:bg-blue-700 dark:hover:bg-sky-600 focus:ring-4 focus:ring-blue-200 dark:focus:ring-sky-800 transition disabled:opacity-50 disabled:cursor-not-allowed"
              >
                {loading ? t("login.sending") : t("login.sendCode")}
              </button>
            </form>
          ) : (
            <form onSubmit={handleVerifyCode} className="space-y-5">
              <div className="text-center">
                <p className="text-sm text-gray-600 dark:text-slate-400 mb-4">
                  {t("login.codeSentTo")}
                </p>
                <p className="font-medium text-gray-900 dark:text-slate-100">{email}</p>
              </div>

              {info && (
                <div className="bg-blue-50 dark:bg-sky-950/40 border border-blue-200 dark:border-sky-900 text-blue-700 dark:text-sky-300 px-4 py-3 rounded-lg">
                  {info}
                </div>
              )}

              {devCode && (
                <div className="bg-indigo-50 dark:bg-indigo-950/40 border border-indigo-200 dark:border-indigo-900 text-indigo-800 dark:text-indigo-200 px-4 py-3 rounded-lg">
                  <p className="mb-1 font-medium">{t("login.devMode")}</p>
                  <p>
                    {t("login.devCurrentCode")}<span className="font-mono font-semibold">{devCode}</span>
                  </p>
                </div>
              )}

              <div ref={codeSectionRef}>
                <label htmlFor="code" className="block text-xs font-medium tracking-[0.08em] uppercase text-gray-700 dark:text-slate-200 mb-2">
                  {t("login.codeLabel")}
                </label>
                <input
                  onAnimationEnd={() => setShaking(false)}
                  id="code"
                  type="text"
                  inputMode="numeric"
                  pattern="[0-9]*"
                  value={code}
                  onChange={(e) => setCode(e.target.value.replace(/\D/g, "").slice(0, 6))}
                  required
                  placeholder="123456"
                  maxLength={6}
                  className={`w-full px-4 py-2.5 border border-gray-300 dark:border-slate-700 rounded-lg bg-white dark:bg-slate-900 text-gray-900 dark:text-slate-100 placeholder-gray-400 dark:placeholder-slate-500 focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none transition text-center text-2xl font-mono tracking-widest${shaking ? " lp-shake" : ""}`}
                />
                <p className="mt-2 text-xs text-gray-500 dark:text-slate-400">
                  {t("login.codeHint")}
                </p>
                <p className="mt-4 mb-2 text-xs font-medium tracking-[0.08em] uppercase text-gray-700 dark:text-slate-300">
                  {t("login.keypad")}
                </p>
                <div className="mt-4 grid grid-cols-3 gap-3">
                  {CODE_PAD_KEYS.map((digit) => (
                    <button
                      key={digit}
                      type="button"
                      disabled={loading}
                      onClick={() => appendCodeDigit(digit)}
                      className="rounded-lg border border-gray-200 dark:border-slate-700 bg-gray-50 dark:bg-slate-800 py-3 text-lg font-semibold text-gray-900 dark:text-slate-100 hover:bg-gray-100 dark:hover:bg-slate-700 transition disabled:opacity-50 disabled:cursor-not-allowed"
                    >
                      {digit}
                    </button>
                  ))}
                  <button
                    type="button"
                    disabled={loading || code.length === 0}
                    onClick={deleteCodeDigit}
                    className="rounded-lg border border-gray-200 dark:border-slate-700 bg-gray-50 dark:bg-slate-800 py-3 text-sm font-semibold text-gray-900 dark:text-slate-100 hover:bg-gray-100 dark:hover:bg-slate-700 transition disabled:opacity-50 disabled:cursor-not-allowed"
                  >
                    {t("login.keypadDelete")}
                  </button>
                  <button
                    type="button"
                    disabled={loading}
                    onClick={() => appendCodeDigit("0")}
                    className="rounded-lg border border-gray-200 dark:border-slate-700 bg-gray-50 dark:bg-slate-800 py-3 text-lg font-semibold text-gray-900 dark:text-slate-100 hover:bg-gray-100 dark:hover:bg-slate-700 transition disabled:opacity-50 disabled:cursor-not-allowed"
                  >
                    0
                  </button>
                  <button
                    type="button"
                    disabled={loading || code.length !== 6}
                    onClick={() => void submitVerifyCode()}
                    className="rounded-lg border border-blue-600 dark:border-sky-500 bg-blue-600 dark:bg-sky-500 py-3 text-sm font-semibold text-white hover:bg-blue-700 dark:hover:bg-sky-600 transition disabled:opacity-50 disabled:cursor-not-allowed"
                  >
                    {t("login.keypadConfirm")}
                  </button>
                </div>
              </div>

              <div className="flex flex-col sm:flex-row gap-3">
                <button
                  type="button"
                  onClick={handleBackToEmail}
                  className="w-full sm:flex-1 bg-gray-100 dark:bg-slate-800 text-gray-700 dark:text-slate-100 py-3 rounded-lg font-medium hover:bg-gray-200 dark:hover:bg-slate-700 transition"
                >
                  {t("login.backToEmail")}
                </button>
                <button
                  type="submit"
                  disabled={loading || verified}
                  className={[
                    "w-full sm:flex-1 inline-flex items-center justify-center gap-2 text-white py-3 rounded-lg font-medium focus:ring-4 focus:ring-blue-200 dark:focus:ring-sky-800 transition-colors duration-300 disabled:cursor-not-allowed",
                    verified
                      ? "bg-emerald-500 dark:bg-emerald-500"
                      : "bg-blue-600 dark:bg-sky-500 hover:bg-blue-700 dark:hover:bg-sky-600 disabled:opacity-50",
                  ].join(" ")}
                >
                  {verified ? (
                    <svg viewBox="0 0 16 16" className="h-4 w-4" aria-hidden>
                      <path d="M3.5 8.5 6.5 11.5 12.5 4.5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" pathLength={1} className="lp-check" />
                    </svg>
                  ) : null}
                  {loading || verified ? t("login.verifying") : t("login.verifyAndLogin")}
                </button>
              </div>

              <button
                type="button"
                onClick={handleSendCode}
                className="w-full text-blue-600 hover:text-blue-700 dark:text-sky-400 dark:hover:text-sky-300 font-medium transition"
              >
                {t("login.resend")}
              </button>
            </form>
          )}

          <div className="mt-6 text-center text-xs text-gray-500 dark:text-slate-400">
            <p>{t("login.secureNote")}</p>
          </div>
        </div>
      </div>
    </div>
    </ClientOnly>
  );
}
