import { useEffect, useState, type MouseEvent } from "react";
import { Link, useLocation } from "@remix-run/react";
import { BrandLockup } from "~/components/BrandMark";
import type { AppHeaderUser } from "~/components/AppHeader";
import { LanguageSwitcher } from "~/components/LanguageSwitcher";
import { useT } from "~/i18n/I18nProvider";

interface LandingHeaderProps {
  user: AppHeaderUser;
  onLogout: () => void;
  /** Transparent over a hero until the page scrolls (home page). */
  overlay?: boolean;
}

const NAV_LINK =
  "rounded-full px-3 py-1.5 transition-colors hover:bg-brand-ink/[0.05] hover:text-brand-ink active:opacity-70";

function scrollToSection(e: MouseEvent<HTMLAnchorElement>, hash: string) {
  e.preventDefault();
  const element = document.querySelector(hash);
  if (element) {
    element.scrollIntoView({ behavior: "smooth", block: "start" });
    // Update URL without triggering scroll
    history.pushState(null, "", hash);
  }
}

export function LandingHeader({ user, onLogout, overlay = false }: LandingHeaderProps) {
  const displayName = user?.displayName || user?.username || user?.email;
  const location = useLocation();
  const t = useT();
  const [scrolled, setScrolled] = useState(false);

  useEffect(() => {
    if (!overlay) return;
    const onScroll = () => setScrolled(window.scrollY > 12);
    onScroll();
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, [overlay]);

  const solid = !overlay || scrolled;

  const handleSectionNav = (e: MouseEvent<HTMLAnchorElement>, hash: string) => {
    if (location.pathname !== "/") return;
    scrollToSection(e, hash);
  };

  return (
    <header
      className={[
        "lp-header sticky top-0 z-40 border-b",
        solid
          ? "border-brand-ink/[0.06] bg-brand-paper/80 shadow-[0_1px_0_rgba(255,255,255,0.6)_inset] backdrop-blur-xl"
          : "border-transparent bg-transparent",
      ].join(" ")}
    >
      <div className="mx-auto max-w-7xl px-4 py-3 md:px-6">
        <div className="flex items-center justify-between gap-4">
          <Link to="/" className="group flex min-w-0 items-center" aria-label={t("app.title")}>
            <BrandLockup
              title={t("app.title")}
              compact
              markClassName="h-[1.9rem] w-[1.9rem] transition-transform duration-700 ease-out group-hover:-rotate-[24deg]"
            />
          </Link>

          <nav className={["hidden lg:flex items-center gap-0.5 text-sm", solid ? "text-brand-muted" : "text-brand-ink/80"].join(" ")}>
            <Link
              to="/download"
              className={NAV_LINK}
            >
              {t("nav.download")}
            </Link>
            <Link
              to="/wiki"
              className={NAV_LINK}
            >
              {t("nav.wiki")}
            </Link>
            <Link
              to="/#problem"
              onClick={(e) => handleSectionNav(e, "#problem")}
              className={NAV_LINK}
            >
              {t("nav.problem")}
            </Link>
            <Link
              to="/#demo"
              onClick={(e) => handleSectionNav(e, "#demo")}
              className={NAV_LINK}
            >
              {t("nav.demo")}
            </Link>
            <Link
              to="/#philosophy"
              onClick={(e) => handleSectionNav(e, "#philosophy")}
              className={NAV_LINK}
            >
              {t("nav.philosophy")}
            </Link>
            <Link
              to="/#privacy"
              onClick={(e) => handleSectionNav(e, "#privacy")}
              className={NAV_LINK}
            >
              {t("nav.privacy")}
            </Link>
          </nav>

          <div className="flex items-center gap-2">
            <LanguageSwitcher />
            <Link
              to="/app"
              reloadDocument
              className="lp-cta hidden rounded-full bg-brand-ink px-4 py-2 text-sm font-medium text-white transition hover:bg-brand-wine-deep sm:inline-flex"
            >
              {t("nav.openApp")}
            </Link>

            {user ? (
              <div className="relative group">
                <span className="rounded-full border border-black/10 bg-white px-3 py-2 text-sm text-brand-text hover:bg-brand-primary/35 transition cursor-pointer">
                  {displayName}
                </span>
                <div className="absolute right-0 mt-2 hidden group-hover:block z-50">
                  <Link
                    to="/account"
                    className="mb-2 block rounded-xl border border-black/10 bg-white px-3 py-2 text-sm text-brand-text shadow-sm hover:bg-brand-primary/35 transition"
                  >
                    {t("nav.account")}
                  </Link>
                  <button
                    type="button"
                    onClick={onLogout}
                    className="rounded-xl border border-black/10 bg-white px-3 py-2 text-sm text-brand-text shadow-sm hover:bg-brand-primary/35 transition"
                  >
                    {t("nav.logout")}
                  </button>
                </div>
              </div>
            ) : (
              <Link
                to="/login"
                className="whitespace-nowrap rounded-full border border-brand-ink/10 bg-white/70 px-3 py-2 text-sm text-brand-muted transition hover:bg-white hover:text-brand-ink"
              >
                {t("nav.login")}
              </Link>
            )}
          </div>
        </div>
      </div>
    </header>
  );
}
