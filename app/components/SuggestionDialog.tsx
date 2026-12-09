import { Link, useLocation } from "@remix-run/react";
import { useEffect, useId, useRef, useState } from "react";
import { useT } from "~/i18n/I18nProvider";

/** Feedback type for "suggestion" (matches the app's feedback type list). */
const SUGGESTION_TYPE_INDEX = 2;
const MAX_LEN = 2000;

type Phase = "checking" | "signedOut" | "form" | "sending" | "sent";

interface SuggestionButtonProps {
  className?: string;
  children?: React.ReactNode;
}

/** A text button that opens the "suggest an idea" dialog. */
export function SuggestionButton({ className, children }: SuggestionButtonProps) {
  const t = useT();
  const [open, setOpen] = useState(false);
  return (
    <>
      <button type="button" onClick={() => setOpen(true)} className={className}>
        {children ?? t("suggest.entry")}
      </button>
      <SuggestionDialog open={open} onClose={() => setOpen(false)} />
    </>
  );
}

export function SuggestionDialog({ open, onClose }: { open: boolean; onClose: () => void }) {
  const t = useT();
  const location = useLocation();
  const titleId = useId();
  const [phase, setPhase] = useState<Phase>("checking");
  const [content, setContent] = useState("");
  const [contact, setContact] = useState("");
  const [error, setError] = useState<string | null>(null);
  const textRef = useRef<HTMLTextAreaElement | null>(null);

  // Check the session each time the dialog opens.
  useEffect(() => {
    if (!open) return;
    let cancelled = false;
    setError(null);
    setPhase((p) => (p === "sent" ? "checking" : p === "form" ? "form" : "checking"));
    fetch("/api/auth/me")
      .then((r) => (r.ok ? r.json() : null))
      .then((d) => {
        if (cancelled) return;
        setPhase(d?.authenticated ? "form" : "signedOut");
      })
      .catch(() => !cancelled && setPhase("signedOut"));
    return () => {
      cancelled = true;
    };
  }, [open]);

  useEffect(() => {
    if (open && phase === "form") textRef.current?.focus();
  }, [open, phase]);

  // Escape closes; lock page scroll while open.
  useEffect(() => {
    if (!open) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") onClose();
    };
    document.addEventListener("keydown", onKey);
    const prev = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    return () => {
      document.removeEventListener("keydown", onKey);
      document.body.style.overflow = prev;
    };
  }, [open, onClose]);

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    const text = content.trim();
    if (text.length < 5) {
      setError(t("suggest.tooShort"));
      return;
    }
    setError(null);
    setPhase("sending");
    try {
      const res = await fetch("/api/feedback", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          typeIndex: SUGGESTION_TYPE_INDEX,
          content: text,
          contact: contact.trim() || undefined,
          meta: { platform: "web", page: location.pathname },
        }),
      });
      if (res.status === 401) {
        setPhase("signedOut");
        return;
      }
      if (!res.ok) throw new Error(String(res.status));
      setContent("");
      setContact("");
      setPhase("sent");
    } catch {
      setError(t("suggest.error"));
      setPhase("form");
    }
  };

  return (
    <div
      className="sg-root fixed inset-0 z-[60] flex items-end justify-center p-0 sm:items-center sm:p-6"
      data-open={open}
      aria-hidden={!open}
    >
      <div className="sg-backdrop absolute inset-0 bg-brand-plum/40 backdrop-blur-[2px]" onClick={onClose} aria-hidden />
      <div
        role="dialog"
        aria-modal="true"
        aria-labelledby={titleId}
        className="sg-panel relative w-full max-w-lg rounded-t-[2rem] bg-brand-paper p-6 text-brand-ink shadow-[0_30px_80px_rgba(42,28,33,0.35)] sm:rounded-[2rem] sm:p-8"
      >
        <button
          type="button"
          onClick={onClose}
          aria-label={t("suggest.close")}
          className="absolute end-4 top-4 flex h-9 w-9 items-center justify-center rounded-full text-brand-muted transition-colors hover:bg-brand-ink/5 hover:text-brand-ink"
        >
          <svg viewBox="0 0 16 16" className="h-4 w-4" aria-hidden>
            <path d="M4 4l8 8M12 4l-8 8" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" />
          </svg>
        </button>

        {phase === "sent" ? (
          <div className="py-6 text-center">
            <div className="mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-brand-wine text-white">
              <svg viewBox="0 0 24 24" className="h-6 w-6" aria-hidden>
                <path d="M5 12.5l4.5 4.5L19 7.5" fill="none" stroke="currentColor" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" pathLength={1} className="lp-check" />
              </svg>
            </div>
            <h2 id={titleId} className="mt-6 font-display text-3xl">
              {t("suggest.thanksTitle")}
            </h2>
            <p className="mx-auto mt-3 max-w-sm text-sm leading-relaxed text-brand-muted">{t("suggest.thanksBody")}</p>
            <button
              type="button"
              onClick={onClose}
              className="lp-cta mt-8 inline-flex rounded-full bg-brand-ink px-6 py-3 text-sm font-medium text-white hover:bg-brand-wine-deep"
            >
              {t("suggest.close")}
            </button>
          </div>
        ) : phase === "signedOut" ? (
          <div className="py-4">
            <h2 id={titleId} className="pe-10 font-display text-3xl">
              {t("suggest.loginTitle")}
            </h2>
            <p className="mt-3 text-sm leading-relaxed text-brand-muted">{t("suggest.loginBody")}</p>
            <Link
              to="/login"
              className="lp-cta mt-8 inline-flex rounded-full bg-brand-wine px-6 py-3 text-sm font-medium text-white hover:bg-brand-wine-deep"
            >
              {t("suggest.loginCta")}
            </Link>
          </div>
        ) : (
          <form onSubmit={submit} noValidate>
            <h2 id={titleId} className="pe-10 font-display text-3xl">
              {t("suggest.title")}
            </h2>
            <p className="mt-3 text-sm leading-relaxed text-brand-muted">{t("suggest.body")}</p>

            <div className="relative mt-6">
              <textarea
                ref={textRef}
                value={content}
                onChange={(e) => setContent(e.target.value.slice(0, MAX_LEN))}
                rows={5}
                placeholder={t("suggest.placeholder")}
                disabled={phase === "checking"}
                className="block w-full resize-none rounded-2xl border border-brand-ink/10 bg-white px-4 pb-8 pt-3.5 text-[15px] leading-relaxed text-brand-ink placeholder:text-brand-muted/70 focus:border-brand-wine/40 focus:outline-none focus:ring-4 focus:ring-brand-wine/10"
              />
              <span className="pointer-events-none absolute bottom-3 end-4 text-xs tabular-nums text-brand-muted/70">
                {content.length}/{MAX_LEN}
              </span>
            </div>

            <label className="mt-4 block">
              <span className="text-xs font-medium text-brand-muted">{t("suggest.contact")}</span>
              <input
                value={contact}
                onChange={(e) => setContact(e.target.value.slice(0, 200))}
                placeholder={t("suggest.contactPlaceholder")}
                className="mt-1.5 block w-full rounded-full border border-brand-ink/10 bg-white px-4 py-2.5 text-sm text-brand-ink placeholder:text-brand-muted/70 focus:border-brand-wine/40 focus:outline-none focus:ring-4 focus:ring-brand-wine/10"
              />
            </label>

            {error ? (
              <p role="alert" className="mt-4 text-sm text-brand-wine">
                {error}
              </p>
            ) : null}

            <div className="mt-7 flex items-center justify-end gap-3">
              <button
                type="button"
                onClick={onClose}
                className="rounded-full px-5 py-3 text-sm font-medium text-brand-muted transition-colors hover:text-brand-ink"
              >
                {t("suggest.cancel")}
              </button>
              <button
                type="submit"
                disabled={phase !== "form"}
                className="lp-cta inline-flex items-center gap-2 rounded-full bg-brand-wine px-7 py-3 text-sm font-medium text-white shadow-[0_12px_28px_rgba(140,59,77,0.25)] hover:bg-brand-wine-deep disabled:opacity-60"
              >
                {phase === "sending" ? (
                  <span className="h-3.5 w-3.5 animate-spin rounded-full border-2 border-white/30 border-t-white" aria-hidden />
                ) : null}
                {phase === "sending" ? t("suggest.sending") : t("suggest.submit")}
              </button>
            </div>
          </form>
        )}
      </div>
    </div>
  );
}
