import { Link } from "@remix-run/react";
import { BrandLockup } from "~/components/BrandMark";
import { SuggestionButton } from "~/components/SuggestionDialog";
import { GITHUB_REPO_URL } from "~/constants/app";
import { useT } from "~/i18n/I18nProvider";

interface LandingFooterProps {
  /** Adds the oversized wordmark used to close the home page. */
  showWordmark?: boolean;
}

export function LandingFooter({ showWordmark = false }: LandingFooterProps) {
  const t = useT();
  return (
    <footer className="relative overflow-hidden border-t border-brand-ink/[0.06] bg-brand-paper">
      <div className="mx-auto max-w-7xl px-4 py-12 md:px-6">
        <div className="flex flex-col gap-8 md:flex-row md:items-end md:justify-between">
          <div className="max-w-md">
            <BrandLockup title={t("app.title")} />
            <p className="mt-4 font-display text-lg leading-relaxed text-brand-ink/80">{t("footer.tagline")}</p>
          </div>
          <div className="flex flex-wrap items-center gap-x-6 gap-y-3 text-sm text-brand-muted">
            <Link to="/download" className="transition-colors hover:text-brand-ink">
              {t("footer.downloadApp")}
            </Link>
            <Link to="/wiki" className="transition-colors hover:text-brand-ink">
              {t("nav.wiki")}
            </Link>
            <a href={GITHUB_REPO_URL} target="_blank" rel="noreferrer" className="transition-colors hover:text-brand-ink">
              GitHub
            </a>
            <SuggestionButton className="inline-flex items-center gap-1.5 rounded-full border border-brand-wine/20 px-3 py-1.5 text-brand-wine transition-colors hover:border-brand-wine/40 hover:bg-brand-wine/5" />
            <div className="flex items-center gap-1">
              <span>© {new Date().getFullYear()} ·</span>
              <a href="https://d1v.ai" target="_blank" rel="noreferrer" className="transition-colors hover:text-brand-ink">
                {t("footer.builtWith")}
              </a>
            </div>
          </div>
        </div>
      </div>
      {showWordmark ? (
        <div
          aria-hidden
          className="pointer-events-none -mb-[0.12em] select-none whitespace-nowrap text-center font-script text-[21vw] font-bold leading-none text-brand-mauve/35 md:text-[18vw]"
        >
          FlowSense
        </div>
      ) : null}
    </footer>
  );
}
