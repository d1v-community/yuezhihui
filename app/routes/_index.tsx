import type { ShouldRevalidateFunction } from "@remix-run/react";
import { isLocaleOnlyChange } from "~/i18n/locales";
import { json, type LoaderFunctionArgs, type MetaFunction, type SerializeFrom } from "@remix-run/node";
import { Link, useLoaderData, useLocation, useNavigate } from "@remix-run/react";
import { useEffect, useState } from "react";
import { getUserFromRequest } from "~/utils/auth.server";
import { getEnvWarningMessage } from "~/utils/env.server";
import { LandingHeader } from "~/components/landing/LandingHeader";
import { LandingFooter } from "~/components/landing/LandingFooter";
import { Reveal } from "~/components/landing/Reveal";
import { SloganReveal } from "~/components/landing/SloganReveal";
import { CycleRing } from "~/components/landing/CycleRing";
import { HeroFigure } from "~/components/landing/HeroFigure";
import { InteractiveTimelineDemo } from "~/components/landing/InteractiveTimelineDemo";
import { useT } from "~/i18n/I18nProvider";
import { getMetaI18n } from "~/i18n/meta";
import { clearClientAuth } from "~/utils/clientAuth";

export const meta: MetaFunction = ({ matches }) => {
  const { t } = getMetaI18n(matches);
  return [
    { title: t("app.title") },
    { name: "description", content: t("meta.default.description") },
  ];
};

export const shouldRevalidate: ShouldRevalidateFunction = ({ currentUrl, nextUrl, defaultShouldRevalidate }) =>
  isLocaleOnlyChange(currentUrl, nextUrl) ? false : defaultShouldRevalidate;

export const loader = async ({ request }: LoaderFunctionArgs) => {
  const user = await getUserFromRequest(request);
  const envWarning = getEnvWarningMessage();

  return json({ user, envWarning });
};

type LoaderData = SerializeFrom<typeof loader>;

export default function Index() {
  const { user, envWarning } = useLoaderData<typeof loader>();
  const navigate = useNavigate();
  const location = useLocation();
  const t = useT();
  const [clientUser, setClientUser] = useState<LoaderData["user"]>(user);

  useEffect(() => {
    // Ensure client reflects latest auth state (token/cookie changes)
    fetch("/api/auth/me")
      .then((r) => (r.ok ? r.json() : null))
      .then((d) => {
        if (d && d.authenticated) setClientUser(d.user);
        else setClientUser(null);
      })
      .catch(() => {
        // noop: 静默处理网络错误
      });
  }, []);

  useEffect(() => {
    if (!location.hash) return;
    const element = document.querySelector(location.hash);
    if (!element) return;

    requestAnimationFrame(() => {
      element.scrollIntoView({ behavior: "smooth", block: "start" });
    });
  }, [location.hash]);

  const handleLogout = async () => {
    try {
      await fetch("/api/auth/logout", { method: "POST" });
    } finally {
      try {
        clearClientAuth();
      } catch {
        // noop: 静默处理清理 token 失败
      }
      // 立即更新用户状态为null，确保UI正确反映登录状态
      setClientUser(null);
      navigate("/", { replace: true });
    }
  };

  const effectiveUser = clientUser ?? user;

  const features = [
    { title: t("landing.hero.feature1.title"), desc: t("landing.hero.feature1.desc") },
    { title: t("landing.hero.feature2.title"), desc: t("landing.hero.feature2.desc") },
    { title: t("landing.hero.feature3.title"), desc: t("landing.hero.feature3.desc") },
  ];
  const manifesto = [
    { title: t("landing.problem.card1.title"), desc: t("landing.problem.card1.desc"), tone: "bg-brand-butter/70" },
    { title: t("landing.problem.card2.title"), desc: t("landing.problem.card2.desc"), tone: "bg-brand-peri/70" },
    { title: t("landing.problem.card3.title"), desc: t("landing.problem.card3.desc"), tone: "bg-brand-mauve/60" },
  ];
  const layers = [
    { title: t("landing.philosophy.behavior.title"), desc: t("landing.philosophy.behavior.desc"), glyph: "behavior" as const, tone: "bg-brand-butter" },
    { title: t("landing.philosophy.data.title"), desc: t("landing.philosophy.data.desc"), glyph: "data" as const, tone: "bg-brand-peri" },
    { title: t("landing.philosophy.insight.title"), desc: t("landing.philosophy.insight.desc"), glyph: "insight" as const, tone: "bg-brand-mauve" },
  ];
  const privacy = [
    { title: t("landing.privacy.card1.title"), desc: t("landing.privacy.card1.desc") },
    { title: t("landing.privacy.card2.title"), desc: t("landing.privacy.card2.desc") },
    { title: t("landing.privacy.card3.title"), desc: t("landing.privacy.card3.desc") },
  ];

  return (
    <div className="lp-grain flex min-h-screen flex-col bg-brand-paper text-brand-ink">
      {envWarning ? (
        <div className="relative z-50 w-full border-b border-red-200 bg-red-50 px-4 py-2 text-center text-sm text-red-700">
          {envWarning}
        </div>
      ) : null}

      <div className="lp-scroll-progress" aria-hidden />
      <LandingHeader user={effectiveUser} onLogout={handleLogout} overlay />

      <main className="min-h-0 flex-1">
        {/* ── Hero: a sunrise poster — coral-rose stage, drifting glow, white script ── */}
        {/* Slides under the sticky header by more than its height, so no paper shows above the stage at any header size. */}
        <section className="relative -mt-24 overflow-hidden pt-24">
          <div className="lp-stage absolute inset-0" aria-hidden />
          <HeroAtmosphere />
          {/* Below lg the text column dissolves (display: contents) so the artwork can sit between the title and the buttons. */}
          <div className="relative mx-auto grid max-w-7xl items-center px-4 pb-24 pt-6 md:px-6 md:pb-32 md:pt-20 lg:grid-cols-12 lg:gap-8">
            <div className="contents lg:relative lg:z-10 lg:col-span-6 lg:block">
              <div className="lp-enter inline-flex items-center gap-2.5 justify-self-start rounded-full border border-white/70 bg-white/60 py-1.5 pe-3.5 ps-2 text-xs text-brand-ink/80 shadow-[0_6px_18px_rgba(214,74,110,0.12)] backdrop-blur max-lg:order-1">
                <span className="relative flex h-2 w-2" aria-hidden>
                  <span className="absolute inline-flex h-full w-full rounded-full bg-brand-wine/60 motion-safe:animate-ping" />
                  <span className="relative inline-flex h-2 w-2 rounded-full bg-brand-wine" />
                </span>
                {t("landing.badge.infra")}
                <span className="hidden h-3 w-px bg-brand-ink/20 sm:inline-block" aria-hidden />
                <span className="hidden sm:inline">{t("landing.badge.analytics")}</span>
              </div>

              <div className="relative mt-6 justify-self-start max-lg:order-2 md:mt-9">
                <SloganReveal
                  lines={[t("landing.hero.titleLine1"), t("landing.hero.titleLine2")]}
                  className="lp-script-shadow relative z-[1] origin-bottom-left -rotate-2 ps-1 font-script md:-rotate-3 text-[clamp(3rem,6.6vw,5.75rem)] font-bold leading-[1.12] text-white rtl:origin-bottom-right rtl:rotate-3"
                />
                <Swash className="absolute -bottom-2 start-[4%] h-5 w-[88%] -rotate-2 md:-bottom-3 md:h-7 md:-rotate-3 rtl:rotate-2" />
              </div>

              <p
                className="lp-enter mt-6 max-w-xl text-base leading-relaxed text-brand-ink/80 max-lg:order-5 md:mt-8 md:text-lg"
                style={{ "--lp-delay": "450ms" } as React.CSSProperties}
              >
                {t("landing.hero.subtitle")}
              </p>

              <div
                className="lp-enter mt-2 flex flex-col gap-3 max-lg:order-4 sm:flex-row sm:items-center lg:mt-9"
                style={{ "--lp-delay": "600ms" } as React.CSSProperties}
              >
                <Link
                  to="/download"
                  className="lp-cta lp-cta-idle group inline-flex items-center justify-center gap-2 rounded-full bg-brand-wine px-7 py-3.5 text-sm font-medium text-white shadow-[0_14px_30px_rgba(160,30,66,0.35)] hover:bg-brand-wine-deep"
                >
                  {t("landing.hero.ctaDownload")}
                  <svg viewBox="0 0 16 16" className="h-4 w-4 transition-transform duration-300 group-hover:translate-x-0.5 rtl:-scale-x-100" aria-hidden>
                    <path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round" />
                  </svg>
                </Link>
                <Link
                  to="/app"
                  reloadDocument
                  className="inline-flex items-center justify-center rounded-full border border-white/80 bg-white/70 px-7 py-3.5 text-sm font-medium text-brand-ink backdrop-blur transition hover:bg-white"
                >
                  {t("landing.hero.ctaTry")}
                </Link>
              </div>

              <dl className="mt-12 grid gap-6 border-t border-white/60 pt-8 max-lg:order-6 sm:grid-cols-3 lg:mt-14">
                {features.map((it, i) => (
                  <div
                    key={it.title}
                    className="lp-enter"
                    style={{ "--lp-delay": `${780 + i * 110}ms` } as React.CSSProperties}
                  >
                    <dt className="flex items-baseline gap-2 text-sm font-semibold text-brand-ink">
                      <span className="lp-script-shadow font-script text-xl font-bold text-white tabular-nums">0{i + 1}</span>
                      {it.title}
                    </dt>
                    <dd className="mt-1.5 text-sm leading-relaxed text-brand-ink/75">{it.desc}</dd>
                  </div>
                ))}
              </dl>
            </div>

            <div
              className="lp-enter relative mx-auto w-full max-w-md max-lg:order-3 max-lg:mb-8 max-lg:mt-10 lg:col-span-6 lg:max-w-none"
              style={{ "--lp-delay": "200ms" } as React.CSSProperties}
            >
              <Stripes tone="light" className="absolute -end-[60%] -start-[12%] top-[4%]" delay={300} />
              <Stripes tone="light" className="absolute -end-[60%] -start-[12%] bottom-[6%] opacity-70" delay={520} />
              <Sparkle className="absolute start-[6%] top-[14%] h-5 w-5 text-white" delay={0} />
              <Sparkle className="absolute start-[30%] top-[40%] h-3 w-3 text-brand-butter" delay={900} />
              <Sparkle className="absolute end-[4%] top-[62%] h-4 w-4 text-white" delay={1700} />
              <Sparkle className="absolute end-[26%] bottom-[2%] h-3.5 w-3.5 text-brand-butter" delay={2500} />
              <div className="relative aspect-[1/0.9] lg:aspect-square">
                <div className="relative ms-auto w-[68%] lg:w-[76%]">
                  <div className="lp-sun absolute -inset-[14%] rounded-full" aria-hidden />
                  <CycleRing />
                </div>
                <HeroFigure className="pointer-events-none absolute -bottom-6 -start-[4%] w-[68%] drop-shadow-[0_18px_30px_rgba(160,30,66,0.25)] md:-bottom-20 lg:-bottom-28 lg:w-[72%] rtl:-scale-x-100" />
              </div>
            </div>
          </div>
          <HeroWave />
        </section>

        {/* ── 01 Problem: three soft cards, each with its own colour wash ── */}
        <section id="problem" className="scroll-mt-16 bg-brand-paper">
          <div className="mx-auto max-w-7xl px-4 py-24 md:px-6 md:py-32">
            <Reveal>
              <div className="grid gap-8 lg:grid-cols-12">
                <div className="lg:col-span-7">
                  <SectionLabel index="01">{t("landing.problem.eyebrow")}</SectionLabel>
                  <h2 className="mt-5 font-display text-[clamp(2rem,4.4vw,3.5rem)] leading-[1.1] tracking-[-0.015em] text-brand-ink">
                    {t("landing.problem.title")}
                  </h2>
                </div>
                <p className="text-lg leading-relaxed text-brand-ink/65 lg:col-span-5 lg:pt-14">
                  {t("landing.problem.body")}
                </p>
              </div>
            </Reveal>

            <div className="mt-14 grid gap-6 md:mt-16 md:grid-cols-3">
              {manifesto.map((it, i) => (
                <Reveal key={it.title} delay={i * 120} className="h-full">
                  <article className="lp-lift relative h-full overflow-hidden rounded-[2rem] border border-brand-ink/[0.06] bg-white px-8 pb-9 pt-28 shadow-[0_10px_30px_rgba(95,38,50,0.06)]">
                    <span aria-hidden className={["absolute -end-12 -top-14 h-44 w-44 rounded-full", it.tone].join(" ")} />
                    <span aria-hidden className="absolute -end-20 top-6 h-2 w-72 -rotate-12 bg-brand-petal" />
                    <span className="absolute start-8 top-7 font-script text-5xl font-bold leading-none text-brand-wine tabular-nums">
                      0{i + 1}
                    </span>
                    <h3 className="font-display text-[1.7rem] leading-tight text-brand-ink">{it.title}</h3>
                    <p className="mt-3 text-base leading-relaxed text-brand-muted">{it.desc}</p>
                  </article>
                </Reveal>
              ))}
            </div>
          </div>
        </section>

        {/* ── 02 Demo: deep mauve stage, the product does the talking ── */}
        <section id="demo" className="relative scroll-mt-16 overflow-hidden bg-brand-mauve-deep text-white">
          <Stripes className="absolute -end-[20%] start-[45%] top-16 opacity-25" />
          <div className="relative mx-auto max-w-7xl px-4 py-24 md:px-6 md:py-32">
            <Reveal>
              <div className="grid gap-8 lg:grid-cols-12 lg:items-end">
                <div className="lg:col-span-7">
                  <SectionLabel index="02" tone="dark">
                    {t("landing.demo.eyebrow")}
                  </SectionLabel>
                  <h2 className="mt-5 font-display text-[clamp(2rem,4.4vw,3.5rem)] leading-[1.1] tracking-[-0.015em]">
                    {t("landing.demo.title")}
                  </h2>
                </div>
                <p className="text-lg leading-relaxed text-white/85 lg:col-span-5">{t("landing.demo.body")}</p>
              </div>
            </Reveal>

            <Reveal className="mt-14 md:mt-16" delay={120}>
              <div className="rounded-[2rem] bg-gradient-to-b from-white/50 to-white/10 p-px shadow-[0_40px_100px_rgba(60,30,40,0.35)]">
                <InteractiveTimelineDemo className="rounded-[calc(2rem-1px)] bg-brand-paper p-5 text-brand-ink md:p-8" />
              </div>
            </Reveal>
          </div>
        </section>

        {/* ── 03 Philosophy: a pipeline, not three boxes ───────── */}
        <section id="philosophy" className="scroll-mt-16 bg-brand-petal/60">
          <div className="mx-auto max-w-7xl px-4 py-24 md:px-6 md:py-32">
            <Reveal>
              <div className="text-center">
                <SectionLabel index="03" center>
                  {t("landing.philosophy.eyebrow")}
                </SectionLabel>
                <h2 className="mt-5 font-display text-[clamp(2.25rem,5vw,4rem)] leading-tight tracking-[-0.015em] text-brand-ink">
                  {t("landing.philosophy.title")}
                </h2>
              </div>
            </Reveal>

            <Reveal className="mt-16 md:mt-20">
              <div className="relative grid gap-12 md:grid-cols-3 md:gap-8">
                <div aria-hidden className="absolute inset-x-[16.66%] top-10 hidden h-px bg-brand-ink/10 md:block">
                  <div className="lp-pipe-line h-full w-full bg-gradient-to-r from-brand-butter via-brand-mauve to-brand-wine" />
                </div>
                {layers.map((it, i) => (
                  <div key={it.title} className="relative text-center">
                    <div
                      className={[
                        "relative mx-auto flex h-20 w-20 items-center justify-center rounded-full text-brand-ink shadow-[0_14px_34px_rgba(95,38,50,0.14),inset_0_0_0_4px_rgba(255,255,255,0.65)]",
                        it.tone,
                      ].join(" ")}
                    >
                      <LayerGlyph kind={it.glyph} />
                      <span className="absolute -end-1 -top-1 flex h-6 w-6 items-center justify-center rounded-full bg-brand-wine font-display text-[11px] text-white">
                        {i + 1}
                      </span>
                    </div>
                    <h3 className="mt-6 text-sm font-semibold uppercase tracking-[0.14em] text-brand-ink">{it.title}</h3>
                    <p className="mx-auto mt-3 max-w-xs text-base leading-relaxed text-brand-muted">{it.desc}</p>
                  </div>
                ))}
              </div>
            </Reveal>
          </div>
        </section>

        {/* ── 04 Privacy: calm, cool-toned, trust-first split layout ── */}
        <section id="privacy" className="scroll-mt-16 bg-gradient-to-b from-brand-peri/35 to-brand-paper">
          <div className="mx-auto grid max-w-7xl gap-14 px-4 py-24 md:px-6 md:py-32 lg:grid-cols-12 lg:gap-8">
            <Reveal className="lg:col-span-5">
              <SectionLabel index="04">{t("landing.privacy.eyebrow")}</SectionLabel>
              <h2 className="mt-5 font-display text-[clamp(2rem,4.4vw,3.5rem)] leading-[1.1] tracking-[-0.015em] text-brand-ink">
                {t("landing.privacy.title")}
              </h2>
              <p className="mt-6 max-w-md text-lg leading-relaxed text-brand-ink/65">{t("landing.privacy.body")}</p>
              <PrivacyMark className="mt-12 hidden h-40 w-40 lg:block" />
            </Reveal>

            <div className="space-y-4 lg:col-span-6 lg:col-start-7">
              {privacy.map((it, i) => (
                <Reveal key={it.title} delay={i * 120}>
                  <div className="flex gap-5 rounded-[1.75rem] border border-white/80 bg-white/75 p-6 shadow-[0_10px_30px_rgba(70,80,130,0.08)] md:p-7">
                    <span className="mt-0.5 flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-brand-butter text-brand-ink">
                      <svg viewBox="0 0 16 16" className="h-4 w-4" aria-hidden>
                        <path d="M3.5 8.5 6.5 11.5 12.5 4.5" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" />
                      </svg>
                    </span>
                    <div>
                      <h3 className="font-display text-2xl text-brand-ink">{it.title}</h3>
                      <p className="mt-2 text-base leading-relaxed text-brand-muted">{it.desc}</p>
                    </div>
                  </div>
                </Reveal>
              ))}
            </div>
          </div>
        </section>

        {/* ── Closing CTA: the poster again, smaller ───────────── */}
        <section className="bg-brand-paper">
          <div className="mx-auto max-w-7xl px-4 pb-24 md:px-6 md:pb-32">
            <Reveal>
              <div className="relative overflow-hidden rounded-[2.5rem] bg-brand-mauve-deep px-8 py-16 text-white shadow-[0_40px_100px_rgba(95,38,50,0.28)] md:px-16 md:py-24">
                <Stripes className="absolute -end-[20%] start-[40%] top-10 opacity-30" />
                <HeroFigure className="pointer-events-none absolute -bottom-14 end-6 hidden w-80 lg:block rtl:-scale-x-100" />
                <div className="relative max-w-2xl">
                  <h2 className="lp-script-shadow font-script text-[clamp(2.25rem,4.8vw,4rem)] font-bold leading-[1.15]">
                    {t("landing.cta.title")}
                  </h2>
                  <p className="mt-5 text-lg leading-relaxed text-white/85">{t("landing.cta.body")}</p>
                  <div className="mt-10 flex flex-col gap-3 sm:flex-row">
                    <Link
                      to="/download"
                      className="lp-cta inline-flex items-center justify-center rounded-full bg-brand-butter px-7 py-3.5 text-sm font-semibold text-brand-ink hover:bg-[#F8D988]"
                    >
                      {t("landing.cta.download")}
                    </Link>
                    <Link
                      to="/app"
                      reloadDocument
                      className="inline-flex items-center justify-center rounded-full border border-white/50 px-7 py-3.5 text-sm font-medium text-white transition hover:border-white/80 hover:bg-white/10"
                    >
                      {t("landing.cta.openWeb")}
                    </Link>
                  </div>
                </div>
              </div>
            </Reveal>
          </div>
        </section>
      </main>

      <LandingFooter showWordmark />
    </div>
  );
}

/** Diagonal pale bands, the poster's signature background motif. `light` is for the bright hero stage. */
function Stripes({ className, delay = 0, tone = "petal" }: { className?: string; delay?: number; tone?: "petal" | "light" }) {
  const c = tone === "light" ? ["bg-white/45", "bg-white/40", "bg-white/40", "bg-white/35"] : ["bg-brand-petal/55", "bg-brand-petal/45", "bg-brand-petal/45", "bg-brand-petal/40"];
  const bands = [`h-16 ${c[0]}`, `mt-3 h-1.5 ${c[1]}`, `mt-2 h-1.5 ${c[2]}`, `mt-3 h-9 ${c[3]}`];
  return (
    <div aria-hidden className={["pointer-events-none -rotate-12 rtl:rotate-12", className].filter(Boolean).join(" ")}>
      {bands.map((band, i) => (
        <div key={band} className={`lp-band ${band}`} style={{ "--lp-delay": `${delay + i * 120}ms` } as React.CSSProperties} />
      ))}
    </div>
  );
}

// Petals and bubbles that drift up through the hero. Fixed values keep server and client markup identical.
const FLOATERS = [
  { x: 6, s: 10, d: 0, t: 13, k: "bubble" },
  { x: 18, s: 14, d: 4.5, t: 16, k: "petal" },
  { x: 31, s: 7, d: 2, t: 11, k: "bubble" },
  { x: 44, s: 12, d: 7, t: 15, k: "petal" },
  { x: 57, s: 9, d: 1, t: 12, k: "bubble" },
  { x: 68, s: 16, d: 5.5, t: 17, k: "petal" },
  { x: 79, s: 8, d: 3, t: 12, k: "bubble" },
  { x: 90, s: 12, d: 8.5, t: 14, k: "petal" },
] as const;

/** Living background for the hero: two slow glows, a sweeping light, and petals rising. */
function HeroAtmosphere() {
  return (
    <div aria-hidden className="pointer-events-none absolute inset-0 overflow-hidden">
      <span className="lp-glow lp-glow-a" />
      <span className="lp-glow lp-glow-b" />
      <span className="lp-glow lp-glow-c" />
      <span className="lp-sheen" />
      {FLOATERS.map((f, i) => (
        <span
          key={i}
          className={`lp-floater lp-floater-${f.k}`}
          style={
            {
              insetInlineStart: `${f.x}%`,
              width: f.s,
              height: f.s,
              "--lp-delay": `${f.d}s`,
              "--lp-dur": `${f.t}s`,
            } as React.CSSProperties
          }
        />
      ))}
    </div>
  );
}

/** Hand-drawn butter swash under the slogan; it draws itself once the letters land. */
function Swash({ className }: { className?: string }) {
  return (
    <svg viewBox="0 0 300 24" preserveAspectRatio="none" aria-hidden className={["pointer-events-none overflow-visible", className].filter(Boolean).join(" ")}>
      <path
        d="M4 16C60 7 128 5 196 8c38 2 70 5 100 10"
        pathLength={1}
        fill="none"
        stroke="#FFE08A"
        strokeWidth="9"
        strokeLinecap="round"
        className="lp-swash"
      />
      <path d="M40 21c50-5 110-6 170-3" pathLength={1} fill="none" stroke="#FFFFFF" strokeOpacity="0.8" strokeWidth="3" strokeLinecap="round" className="lp-swash lp-swash-2" />
    </svg>
  );
}

/** Soft wave where the hero meets the paper below; it rolls slowly sideways. */
function HeroWave() {
  const d = "M0 40C120 12 240 12 360 40s240 28 360 0 240-28 360 0 240 28 360 0V80H0Z";
  return (
    <div aria-hidden className="pointer-events-none absolute inset-x-0 bottom-0 h-10 overflow-hidden md:h-14">
      <svg viewBox="0 0 1440 80" preserveAspectRatio="none" className="lp-wave absolute bottom-0 start-0 h-full w-[200%]">
        <path d={d} fill="#FAF6F2" fillOpacity="0.45" transform="translate(-180 6)" />
        <path d={d} fill="#FAF6F2" />
      </svg>
    </div>
  );
}

/** Four-point sparkle that twinkles on the poster stage. */
function Sparkle({ className, delay = 0 }: { className?: string; delay?: number }) {
  return (
    <svg
      viewBox="0 0 24 24"
      aria-hidden
      className={["lp-twinkle pointer-events-none", className].filter(Boolean).join(" ")}
      style={{ "--lp-delay": `${delay}ms` } as React.CSSProperties}
    >
      <path d="M12 0c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12Z" fill="currentColor" />
    </svg>
  );
}

function SectionLabel({
  index,
  children,
  tone = "light",
  center = false,
}: {
  index: string;
  children: React.ReactNode;
  tone?: "light" | "dark";
  center?: boolean;
}) {
  return (
    <div
      className={[
        "flex items-center gap-3 font-script text-2xl font-bold leading-none",
        center ? "justify-center" : "",
        tone === "dark" ? "text-brand-butter" : "text-brand-wine",
      ].join(" ")}
    >
      <span className="font-display text-sm font-normal tabular-nums">{index}</span>
      <span className={["h-px w-8", tone === "dark" ? "bg-white/40" : "bg-brand-wine/30"].join(" ")} aria-hidden />
      {children}
    </div>
  );
}

/** Abstract glyphs for the three layers — no anatomy, only rhythm and data. */
function LayerGlyph({ kind }: { kind: "behavior" | "data" | "insight" }) {
  const common = { fill: "none", stroke: "currentColor", strokeWidth: 1.6, strokeLinecap: "round" as const };
  return (
    <svg viewBox="0 0 24 24" className="h-6 w-6" aria-hidden>
      {kind === "behavior" ? (
        <>
          <path d="M3 17h18" {...common} strokeOpacity={0.35} />
          {[5, 9, 13, 17].map((x, i) => (
            <circle key={x} cx={x} cy={17 - [3, 7, 9, 5][i]!} r="1.6" fill="currentColor" />
          ))}
        </>
      ) : kind === "data" ? (
        <path d="M3 16c2.5 0 3-9 6-9s3 10 6 10 3.5-6 6-6" {...common} />
      ) : (
        <>
          <circle cx="12" cy="12" r="8" {...common} strokeOpacity={0.35} />
          <path d="M12 4a8 8 0 0 1 8 8" {...common} />
          <circle cx="12" cy="12" r="2.2" fill="currentColor" />
        </>
      )}
    </svg>
  );
}

/** Concentric rings with a protected core — "your data stays at the centre". */
function PrivacyMark({ className }: { className?: string }) {
  return (
    <svg viewBox="0 0 160 160" className={className} aria-hidden>
      {[72, 56, 40].map((r, i) => (
        <circle
          key={r}
          cx="80"
          cy="80"
          r={r}
          fill="none"
          stroke="#8C3B4D"
          strokeOpacity={0.12 + i * 0.1}
          strokeDasharray={i === 0 ? "3 6" : undefined}
        />
      ))}
      <circle cx="80" cy="80" r="22" fill="#8C3B4D" fillOpacity="0.1" />
      <rect x="71" y="78" width="18" height="14" rx="3" fill="#8C3B4D" />
      <path d="M74 78v-4a6 6 0 0 1 12 0v4" fill="none" stroke="#8C3B4D" strokeWidth="2.4" />
    </svg>
  );
}
