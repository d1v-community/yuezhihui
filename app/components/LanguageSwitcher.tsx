import { useLocation, useNavigate, useNavigation } from "@remix-run/react";
import { useEffect, useId, useRef, useState } from "react";
import { useI18n } from "~/i18n/I18nProvider";
import { LOCALES, LOCALE_COOKIE, LOCALE_QUERY_PARAM, type LocaleCode } from "~/i18n/locales";

interface LanguageSwitcherProps {
  /** Overrides the trigger button's classes. */
  className?: string;
}

const DEFAULT_TRIGGER =
  "inline-flex items-center gap-1.5 rounded-full border border-brand-ink/10 bg-white/60 px-3 py-2 text-sm text-brand-muted backdrop-blur transition hover:bg-white hover:text-brand-ink focus:outline-none focus-visible:ring-2 focus-visible:ring-brand-wine/40";

function GlobeIcon({ className }: { className?: string }) {
  return (
    <svg viewBox="0 0 16 16" className={className} aria-hidden>
      <g fill="none" stroke="currentColor" strokeWidth="1.3">
        <circle cx="8" cy="8" r="6.25" />
        <path d="M1.75 8h12.5M8 1.75c1.8 1.9 2.6 4 2.6 6.25S9.8 12.35 8 14.25M8 1.75C6.2 3.65 5.4 5.75 5.4 8s.8 4.35 2.6 6.25" />
      </g>
    </svg>
  );
}

/**
 * Language picker: a quiet pill that opens a grid of all locales in their own
 * script. Selecting one persists the cookie immediately and swaps messages via
 * a root-loader revalidation (page loaders opt out, so it is instant).
 */
export function LanguageSwitcher({ className }: LanguageSwitcherProps) {
  const { locale, t } = useI18n();
  const location = useLocation();
  const navigate = useNavigate();
  const navigation = useNavigation();
  const [open, setOpen] = useState(false);
  const [pending, setPending] = useState<LocaleCode | null>(null);
  const rootRef = useRef<HTMLDivElement | null>(null);
  const panelId = useId();
  const current = LOCALES.find((l) => l.code === locale) ?? LOCALES[0];

  // Close on outside click / Escape.
  useEffect(() => {
    if (!open) return;
    const onDown = (e: PointerEvent) => {
      if (!rootRef.current?.contains(e.target as Node)) setOpen(false);
    };
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") setOpen(false);
    };
    document.addEventListener("pointerdown", onDown);
    document.addEventListener("keydown", onKey);
    return () => {
      document.removeEventListener("pointerdown", onDown);
      document.removeEventListener("keydown", onKey);
    };
  }, [open]);

  // Clear the pending marker once the new locale has landed.
  useEffect(() => {
    if (pending && (pending === locale || navigation.state === "idle")) setPending(null);
  }, [pending, locale, navigation.state]);

  const choose = (code: LocaleCode) => {
    setOpen(false);
    if (code === locale) return;
    setPending(code);
    try {
      document.cookie = `${LOCALE_COOKIE}=${encodeURIComponent(code)}; Path=/; Max-Age=31536000; SameSite=Lax`;
    } catch {
      // noop
    }
    const params = new URLSearchParams(location.search);
    params.set(LOCALE_QUERY_PARAM, code);
    navigate(`${location.pathname}?${params.toString()}${location.hash}`, {
      replace: true,
      preventScrollReset: true,
    });
  };

  return (
    <div ref={rootRef} className="relative">
      <button
        type="button"
        onClick={() => setOpen((v) => !v)}
        aria-haspopup="listbox"
        aria-expanded={open}
        aria-controls={panelId}
        title={t("common.language")}
        className={className ?? DEFAULT_TRIGGER}
      >
        <GlobeIcon className={["h-4 w-4 shrink-0", pending ? "motion-safe:animate-spin" : ""].join(" ")} />
        <span className="max-w-[6.5rem] truncate">{current.nativeName}</span>
        <svg viewBox="0 0 12 12" className={["h-3 w-3 shrink-0 opacity-60 transition-transform duration-300", open ? "rotate-180" : ""].join(" ")} aria-hidden>
          <path d="M3 4.5 6 7.5l3-3" fill="none" stroke="currentColor" strokeWidth="1.4" strokeLinecap="round" strokeLinejoin="round" />
        </svg>
      </button>

      <div
        id={panelId}
        role="listbox"
        aria-label={t("common.language")}
        data-open={open}
        className="ls-panel absolute end-0 top-full z-50 mt-3 w-[min(30rem,calc(100vw-2rem))] origin-top-right rounded-3xl border border-brand-ink/[0.08] bg-white/95 p-2 shadow-[0_24px_60px_rgba(42,28,33,0.18)] backdrop-blur-xl rtl:origin-top-left"
      >
        <div className="px-3 pb-2 pt-2 text-xs font-medium uppercase tracking-[0.18em] text-brand-muted">{t("common.language")}</div>
        <ul className="grid max-h-[min(24rem,70vh)] grid-cols-2 gap-0.5 overflow-y-auto sm:grid-cols-3">
          {LOCALES.map((l) => {
            const active = l.code === locale;
            return (
              <li key={l.code}>
                <button
                  type="button"
                  role="option"
                  aria-selected={active}
                  lang={l.code}
                  tabIndex={open ? 0 : -1}
                  onClick={() => choose(l.code)}
                  className={[
                    "flex w-full items-center justify-between gap-2 rounded-xl px-3 py-2 text-start text-sm transition-colors",
                    active ? "bg-brand-wine/[0.08] font-medium text-brand-wine-deep" : "text-brand-ink hover:bg-brand-ink/[0.04]",
                  ].join(" ")}
                >
                  <span dir={l.dir} className="truncate">
                    {l.nativeName}
                  </span>
                  {active ? <span className="h-1.5 w-1.5 shrink-0 rounded-full bg-brand-wine" aria-hidden /> : null}
                </button>
              </li>
            );
          })}
        </ul>
      </div>
    </div>
  );
}
