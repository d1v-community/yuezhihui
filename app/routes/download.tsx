import type { ShouldRevalidateFunction } from "@remix-run/react";
import { isLocaleOnlyChange } from "~/i18n/locales";
import { json, type LoaderFunctionArgs, type MetaFunction, type SerializeFrom } from "@remix-run/node";
import { Link, useLoaderData, useNavigate } from "@remix-run/react";
import { useEffect, useState } from "react";
import { BrandMark } from "~/components/BrandMark";
import { LandingFooter } from "~/components/landing/LandingFooter";
import { LandingHeader } from "~/components/landing/LandingHeader";
import { Reveal } from "~/components/landing/Reveal";
import { GITHUB_REPO_URL } from "~/constants/app";
import { useI18n, useT } from "~/i18n/I18nProvider";
import { getMetaI18n, pageTitle } from "~/i18n/meta";
import { getReleaseSummaries, getRepoSummary, type ReleaseSummary } from "~/services/github.server";
import { getUserFromRequest } from "~/utils/auth.server";
import { getEnvWarningMessage } from "~/utils/env.server";
import { clearClientAuth } from "~/utils/clientAuth";

export const meta: MetaFunction = ({ matches }) => {
  const { t } = getMetaI18n(matches);
  return [
    { title: pageTitle(t, t("download.meta.title")) },
    { name: "description", content: t("download.meta.description") },
  ];
};

export const shouldRevalidate: ShouldRevalidateFunction = ({ currentUrl, nextUrl, defaultShouldRevalidate }) =>
  isLocaleOnlyChange(currentUrl, nextUrl) ? false : defaultShouldRevalidate;

export const loader = async ({ request }: LoaderFunctionArgs) => {
  const [user, repo, releases] = await Promise.all([
    getUserFromRequest(request),
    getRepoSummary(),
    getReleaseSummaries(6),
  ]);
  const envWarning = getEnvWarningMessage();

  return json({ envWarning, releases, repo, user });
};

function formatReleaseDate(input: string, locale: string) {
  return new Intl.DateTimeFormat(locale, {
    dateStyle: "long",
    timeStyle: "short",
  }).format(new Date(input));
}

function formatFileSize(size: number, locale: string) {
  const nf = new Intl.NumberFormat(locale, { minimumFractionDigits: 1, maximumFractionDigits: 1 });
  if (size < 1024 * 1024) return `${nf.format(size / 1024)} KB`;
  return `${nf.format(size / (1024 * 1024))} MB`;
}

function formatCount(value: number, locale: string) {
  return new Intl.NumberFormat(locale).format(value);
}

function InlineText({ text }: { text: string }) {
  const t = useT();
  const changelogMatch = text.match(/\*\*Full Changelog\*\*:\s+(https?:\/\/\S+)/);
  if (changelogMatch) {
    return (
      <>
        <span className="text-brand-muted">{t("download.changelogLabel")}</span>{" "}
        <a href={changelogMatch[1]} target="_blank" rel="noreferrer" className="underline decoration-black/20 underline-offset-4 hover:decoration-black/60">
          GitHub Changelog
        </a>
      </>
    );
  }

  return <>{text}</>;
}

function ReleaseNotes({ body }: { body: string }) {
  const blocks = body
    .split(/\n\s*\n/)
    .map((block) => block.trim())
    .filter(Boolean);

  return (
    <div className="space-y-4">
      {blocks.map((block, index) => {
        const lines = block.split("\n").map((line) => line.trim()).filter(Boolean);

        if (block.startsWith("## ")) {
          return (
            <h3 key={`${block}-${index}`} className="text-sm font-semibold uppercase tracking-[0.22em] text-brand-muted">
              {block.replace(/^##\s+/, "")}
            </h3>
          );
        }

        if (lines.every((line) => line.startsWith("- "))) {
          return (
            <ul key={`${block}-${index}`} className="space-y-2 text-sm leading-relaxed text-brand-text">
              {lines.map((line) => (
                <li key={line} className="flex gap-3">
                  <span className="mt-2 h-1.5 w-1.5 shrink-0 rounded-full bg-brand-accent/70" aria-hidden />
                  <span>{line.replace(/^- /, "")}</span>
                </li>
              ))}
            </ul>
          );
        }

        return (
          <p key={`${block}-${index}`} className="text-sm leading-relaxed text-brand-text">
            <InlineText text={block} />
          </p>
        );
      })}
    </div>
  );
}

function Eyebrow({ index, children, tone = "light" }: { index?: string; children: React.ReactNode; tone?: "light" | "dark" }) {
  return (
    <div
      className={[
        "flex items-center gap-3 text-xs font-medium uppercase tracking-[0.18em]",
        tone === "dark" ? "text-white/55" : "text-brand-muted",
      ].join(" ")}
    >
      {index ? (
        <span className={["font-display text-sm tabular-nums", tone === "dark" ? "text-brand-rose" : "text-brand-wine"].join(" ")}>
          {index}
        </span>
      ) : null}
      <span className={["h-px w-8", tone === "dark" ? "bg-white/25" : "bg-brand-ink/20"].join(" ")} aria-hidden />
      {children}
    </div>
  );
}

function ArrowDown({ className }: { className?: string }) {
  return (
    <svg viewBox="0 0 16 16" className={className} aria-hidden>
      <path d="M8 2.5v10M3.5 8.5 8 13l4.5-4.5" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  );
}

function ArrowOut({ className }: { className?: string }) {
  return (
    <svg viewBox="0 0 16 16" className={className} aria-hidden>
      <path d="M5 11 11 5M6 5h5v5" fill="none" stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  );
}

/** The "object" of the page: a quiet plum card holding the build itself. */
function InstallCard({ release }: { release: ReleaseSummary }) {
  const { t, locale } = useI18n();

  return (
    <div className="relative mx-auto w-full max-w-md">
      <div className="absolute -inset-6 rounded-[3rem] bg-[radial-gradient(circle_at_50%_40%,rgba(140,59,77,0.28),transparent_65%)] blur-2xl" aria-hidden />
      <div className="relative overflow-hidden rounded-[2.5rem] bg-brand-plum p-7 text-white shadow-[0_40px_100px_rgba(42,28,33,0.35)] md:p-9">
        <div className="absolute inset-0 bg-[radial-gradient(80%_60%_at_80%_0%,rgba(213,154,145,0.28),transparent_60%),radial-gradient(70%_50%_at_0%_100%,rgba(140,59,77,0.45),transparent_60%)]" aria-hidden />
        <svg viewBox="0 0 200 200" className="absolute -end-16 -top-16 h-64 w-64 text-white/10 motion-safe:animate-lp-spin-slow" aria-hidden>
          <circle cx="100" cy="100" r="92" fill="none" stroke="currentColor" strokeDasharray="2 8" />
          <circle cx="100" cy="8" r="3" fill="#D59A91" />
        </svg>

        <div className="relative">
          <div className="flex items-center gap-4">
            <BrandMark title={t("download.logoAlt")} className="h-16 w-16 drop-shadow-[0_12px_30px_rgba(0,0,0,0.35)]" />
            <div className="min-w-0">
              <div className="text-xs uppercase tracking-[0.2em] text-white/50">FlowSense</div>
              <div className="mt-1 truncate font-display text-2xl">{release.name || release.tagName}</div>
            </div>
          </div>
          <p className="mt-6 text-sm leading-relaxed text-white/65">{t("download.phone.tagline")}</p>

          <ul className="mt-7 divide-y divide-white/10 border-y border-white/10">
            {release.assets.slice(0, 3).map((asset) => (
              <li key={asset.name}>
                <a href={asset.url} className="group flex items-center gap-4 py-4 transition-colors hover:text-brand-blush">
                  <span className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-white/15 transition-colors group-hover:border-brand-rose group-hover:bg-brand-rose/15">
                    <ArrowDown className="h-4 w-4" />
                  </span>
                  <span className="min-w-0 flex-1">
                    <span className="block truncate text-sm font-medium">{asset.name}</span>
                    <span className="mt-0.5 block text-xs text-white/45">
                      {formatFileSize(asset.size, locale)} · {t("download.phone.downloads", { count: formatCount(asset.downloadCount, locale) })}
                    </span>
                  </span>
                </a>
              </li>
            ))}
            {release.assets.length === 0 ? <li className="py-4 text-sm text-white/55">{t("download.feed.noAssets")}</li> : null}
          </ul>

          <div className="mt-6 flex items-center justify-between text-xs text-white/45">
            <span className="font-display text-base text-brand-rose">{release.tagName}</span>
            <span>{formatReleaseDate(release.publishedAt, locale)}</span>
          </div>
        </div>
      </div>
    </div>
  );
}

function Hero({ release }: { release: ReleaseSummary | undefined }) {
  const { t, locale } = useI18n();
  const primaryAsset = release?.assets[0];

  const meta = release
    ? [
        { label: t("download.stat.version"), value: release.tagName },
        { label: t("download.stat.publishedAt"), value: formatReleaseDate(release.publishedAt, locale) },
        { label: t("download.stat.fileSize"), value: primaryAsset ? formatFileSize(primaryAsset.size, locale) : t("download.stat.pending") },
      ]
    : [];

  return (
    <section className="relative -mt-[57px] overflow-hidden pt-[57px]">
      <div className="lp-hero-mist absolute inset-0" aria-hidden />
      <div className="relative mx-auto grid max-w-6xl items-center gap-14 px-5 pb-20 pt-14 md:px-8 md:pb-28 md:pt-24 lg:grid-cols-[1.15fr_0.85fr] lg:gap-16">
        <div>
          <div className="lp-enter" style={{ "--lp-delay": "60ms" } as React.CSSProperties}>
            <div className="inline-flex items-center gap-2.5 rounded-full border border-brand-ink/10 bg-white/60 px-3.5 py-1.5 text-xs font-medium text-brand-muted backdrop-blur">
              <span className="relative flex h-2 w-2">
                <span className="absolute inset-0 rounded-full bg-emerald-500/60 motion-safe:animate-ping" aria-hidden />
                <span className="relative h-2 w-2 rounded-full bg-emerald-500" aria-hidden />
              </span>
              {t("download.badge.latestRelease")}
              {release ? <span className="font-display text-brand-wine">{release.tagName}</span> : null}
            </div>
          </div>

          <h1
            className="lp-enter mt-7 max-w-2xl text-balance font-display text-[clamp(2.5rem,6vw,4.75rem)] leading-[1.06] tracking-tight text-brand-ink"
            style={{ "--lp-delay": "160ms" } as React.CSSProperties}
          >
            {t("download.hero.title")}
          </h1>
          <p
            className="lp-enter mt-6 max-w-xl text-base leading-relaxed text-brand-muted md:text-lg"
            style={{ "--lp-delay": "280ms" } as React.CSSProperties}
          >
            {t("download.hero.body")}
          </p>

          <div className="lp-enter mt-10 flex flex-wrap items-center gap-x-6 gap-y-4" style={{ "--lp-delay": "400ms" } as React.CSSProperties}>
            {primaryAsset ? (
              <a
                href={primaryAsset.url}
                className="lp-cta group inline-flex items-center justify-center gap-2.5 rounded-full bg-brand-wine px-7 py-3.5 text-sm font-medium text-white shadow-[0_14px_30px_rgba(140,59,77,0.28)] hover:bg-brand-wine-deep"
              >
                <ArrowDown className="h-4 w-4 transition-transform duration-300 group-hover:translate-y-0.5" />
                {t("download.downloadAsset", { name: primaryAsset.name })}
              </a>
            ) : (
              <a
                href={`${GITHUB_REPO_URL}/releases`}
                target="_blank"
                rel="noreferrer"
                className="lp-cta inline-flex items-center justify-center rounded-full bg-brand-wine px-7 py-3.5 text-sm font-medium text-white hover:bg-brand-wine-deep"
              >
                {t("download.empty.cta")}
              </a>
            )}
            {release ? (
              <a
                href={release.url}
                target="_blank"
                rel="noreferrer"
                className="group inline-flex items-center gap-1.5 text-sm font-medium text-brand-ink underline decoration-brand-ink/20 underline-offset-[6px] transition-colors hover:decoration-brand-wine"
              >
                {t("download.viewRelease")}
                <ArrowOut className="h-3.5 w-3.5 transition-transform duration-300 group-hover:-translate-y-0.5 group-hover:translate-x-0.5 rtl:-scale-x-100" />
              </a>
            ) : null}
          </div>

          {meta.length ? (
            <dl
              className="lp-enter mt-14 grid max-w-xl grid-cols-3 divide-x divide-brand-ink/10 border-t border-brand-ink/10 rtl:divide-x-reverse"
              style={{ "--lp-delay": "520ms" } as React.CSSProperties}
            >
              {meta.map((item) => (
                <div key={item.label} className="px-4 pt-5 first:ps-0">
                  <dt className="text-xs text-brand-muted">{item.label}</dt>
                  <dd className="mt-1.5 font-display text-lg leading-snug text-brand-ink md:text-xl">{item.value}</dd>
                </div>
              ))}
            </dl>
          ) : null}
        </div>

        <div className="lp-enter" style={{ "--lp-delay": "360ms" } as React.CSSProperties}>
          {release ? (
            <InstallCard release={release} />
          ) : (
            <div className="mx-auto max-w-md rounded-[2.5rem] border border-dashed border-brand-ink/15 bg-white/50 p-10 text-center">
              <BrandMark title={t("download.logoAlt")} className="mx-auto h-16 w-16" />
              <div className="mt-6 font-display text-2xl text-brand-ink">{t("download.empty.title")}</div>
              <p className="mt-3 text-sm leading-relaxed text-brand-muted">{t("download.empty.body")}</p>
            </div>
          )}
        </div>
      </div>
    </section>
  );
}

function ReleaseTimeline({ releases }: { releases: ReleaseSummary[] }) {
  const { t, locale } = useI18n();
  if (releases.length === 0) return null;

  return (
    <section className="border-t border-brand-ink/[0.07] bg-white/40">
      <div className="mx-auto max-w-6xl px-5 py-20 md:px-8 md:py-28">
        <Reveal>
          <div className="flex flex-wrap items-end justify-between gap-6">
            <div>
              <Eyebrow index="01">{t("download.feed.eyebrow")}</Eyebrow>
              <h2 className="mt-5 font-display text-3xl tracking-tight text-brand-ink md:text-5xl">{t("download.feed.title")}</h2>
            </div>
            <a
              href={`${GITHUB_REPO_URL}/releases`}
              target="_blank"
              rel="noreferrer"
              className="group inline-flex items-center gap-1.5 text-sm text-brand-muted transition-colors hover:text-brand-wine"
            >
              {t("download.feed.viewAll")}
              <ArrowOut className="h-3.5 w-3.5 rtl:-scale-x-100" />
            </a>
          </div>
        </Reveal>

        <ol className="relative mt-14 md:mt-20">
          <span className="lp-pipe-line absolute bottom-6 start-[7px] top-2 w-px bg-gradient-to-b from-brand-wine/50 via-brand-ink/15 to-transparent md:start-[calc(12rem+7px)]" aria-hidden />
          {releases.map((release, index) => (
            <li key={release.tagName} className="relative pb-14 last:pb-0 md:pb-20">
              <Reveal delay={Math.min(index, 3) * 80}>
                <div className="grid gap-4 ps-10 md:grid-cols-[12rem_1fr] md:gap-0 md:ps-0">
                  <div className="md:pe-10 md:text-end">
                    <div className="font-display text-2xl text-brand-ink md:text-3xl">{release.tagName}</div>
                    <div className="mt-1 text-xs text-brand-muted">
                      {t("download.feed.publishedOn", { date: formatReleaseDate(release.publishedAt, locale) })}
                    </div>
                  </div>

                  <span
                    className={[
                      "absolute start-0 top-2 flex h-[15px] w-[15px] items-center justify-center rounded-full border-2 md:start-48",
                      index === 0 ? "border-brand-wine bg-brand-paper" : "border-brand-ink/20 bg-brand-paper",
                    ].join(" ")}
                    aria-hidden
                  >
                    {index === 0 ? <span className="h-1.5 w-1.5 rounded-full bg-brand-wine" /> : null}
                    {index === 0 ? <span className="lp-halo absolute -inset-1 rounded-full bg-brand-wine/25" /> : null}
                  </span>

                  <article className="md:ps-12">
                    <div className="flex flex-wrap items-center gap-2 text-xs font-medium uppercase tracking-[0.16em]">
                      <span className={index === 0 ? "text-brand-wine" : "text-brand-muted"}>
                        {index === 0 ? t("download.feed.latest") : t("download.feed.archive")}
                      </span>
                      {release.isPrerelease ? (
                        <span className="rounded-full border border-brand-ink/10 px-2 py-0.5 normal-case tracking-normal text-brand-muted">
                          {t("download.feed.prerelease")}
                        </span>
                      ) : null}
                    </div>
                    <h3 className="mt-2 text-xl font-medium tracking-tight text-brand-ink md:text-2xl">{release.name || release.tagName}</h3>

                    <div className="mt-6 rounded-3xl border border-brand-ink/[0.07] bg-brand-paper/80 p-6 md:p-7">
                      <ReleaseNotes body={release.body || t("download.feed.noNotes")} />
                    </div>

                    {release.assets.length > 0 ? (
                      <div className="mt-5 flex flex-wrap gap-2.5">
                        {release.assets.map((asset) => (
                          <a
                            key={asset.name}
                            href={asset.url}
                            className="lp-lift group inline-flex items-center gap-2.5 rounded-full border border-brand-ink/10 bg-white px-4 py-2 text-sm text-brand-ink"
                          >
                            <ArrowDown className="h-3.5 w-3.5 text-brand-wine" />
                            <span className="font-medium">{asset.name}</span>
                            <span className="text-xs text-brand-muted">
                              {formatFileSize(asset.size, locale)} · {t("download.feed.downloadCount", { count: formatCount(asset.downloadCount, locale) })}
                            </span>
                          </a>
                        ))}
                      </div>
                    ) : (
                      <p className="mt-5 text-sm text-brand-muted">{t("download.feed.noAssets")}</p>
                    )}
                  </article>
                </div>
              </Reveal>
            </li>
          ))}
        </ol>
      </div>
    </section>
  );
}

function OpenSource({ repo }: { repo: SerializeFrom<typeof loader>["repo"] }) {
  const { t, locale } = useI18n();
  const stats = [
    { label: t("download.repo.stars"), value: formatCount(repo.stars, locale) },
    { label: t("download.repo.issues"), value: formatCount(repo.issues, locale) },
    { label: t("download.repo.visibility"), value: repo.visibility },
  ];

  return (
    <section className="bg-brand-plum text-white">
      <div className="relative mx-auto max-w-6xl overflow-hidden px-5 py-20 md:px-8 md:py-28">
        <div className="pointer-events-none absolute -end-40 top-0 h-[28rem] w-[28rem] rounded-full bg-[radial-gradient(circle,rgba(140,59,77,0.55),transparent_65%)] blur-2xl" aria-hidden />
        <div className="relative grid gap-14 lg:grid-cols-[1.1fr_0.9fr] lg:items-end">
          <Reveal>
            <Eyebrow index="02" tone="dark">
              {t("download.repo.eyebrow")}
            </Eyebrow>
            <h2 className="mt-5 max-w-xl text-balance font-display text-3xl leading-tight tracking-tight md:text-5xl">{t("download.repo.title")}</h2>
            <p className="mt-6 max-w-lg text-base leading-relaxed text-white/60">{t("download.repo.body")}</p>
            <div className="mt-10 flex flex-wrap items-center gap-x-6 gap-y-4">
              <a
                href={repo.url}
                target="_blank"
                rel="noreferrer"
                className="lp-cta inline-flex items-center gap-2 rounded-full bg-brand-paper px-7 py-3.5 text-sm font-medium text-brand-wine-deep hover:bg-white"
              >
                {t("download.repo.view")}
                <ArrowOut className="h-3.5 w-3.5 rtl:-scale-x-100" />
              </a>
              <Link
                to="/app"
                reloadDocument
                className="text-sm font-medium text-white/80 underline decoration-white/25 underline-offset-[6px] transition-colors hover:text-white hover:decoration-white/70"
              >
                {t("download.repo.openWeb")}
              </Link>
            </div>
          </Reveal>

          <Reveal delay={120}>
            <div className="rounded-[2rem] border border-white/10 bg-white/[0.04] p-7 backdrop-blur md:p-8">
              <div className="text-xs text-white/45">{t("download.repo.label")}</div>
              <div className="mt-2 break-all font-display text-2xl text-brand-blush">
                {repo.owner}/{repo.name}
              </div>
              <p className="mt-2 text-sm text-white/55">{repo.description ?? t("download.repo.descriptionFallback")}</p>
              <dl className="mt-8 grid grid-cols-3 divide-x divide-white/10 border-t border-white/10 rtl:divide-x-reverse">
                {stats.map((s) => (
                  <div key={s.label} className="px-4 pt-5 first:ps-0">
                    <dt className="text-xs text-white/45">{s.label}</dt>
                    <dd className="mt-1.5 font-display text-2xl capitalize tabular-nums">{s.value}</dd>
                  </div>
                ))}
              </dl>
            </div>
          </Reveal>
        </div>
      </div>
    </section>
  );
}

export default function DownloadPage() {
  const { envWarning, releases, repo, user } = useLoaderData<typeof loader>();
  const navigate = useNavigate();
  const [clientUser, setClientUser] = useState<SerializeFrom<typeof loader>["user"]>(user);

  useEffect(() => {
    fetch("/api/auth/me")
      .then((r) => (r.ok ? r.json() : null))
      .then((data) => {
        if (data && data.authenticated) setClientUser(data.user);
        else setClientUser(null);
      })
      .catch(() => {
        // noop
      });
  }, []);

  const handleLogout = async () => {
    try {
      await fetch("/api/auth/logout", { method: "POST" });
    } finally {
      try {
        clearClientAuth();
      } catch {
        // noop
      }
      setClientUser(null);
      navigate("/download", { replace: true });
    }
  };

  return (
    <div className="lp-grain flex min-h-screen flex-col bg-brand-paper text-brand-ink">
      {envWarning ? (
        <div className="w-full border-b border-red-200 bg-red-50 px-4 py-2 text-center text-sm text-red-700">{envWarning}</div>
      ) : null}

      <div className="lp-scroll-progress" aria-hidden />
      <LandingHeader user={clientUser ?? user} onLogout={handleLogout} overlay />

      <main className="min-h-0 flex-1">
        <Hero release={releases[0]} />
        <ReleaseTimeline releases={releases} />
        <OpenSource repo={repo} />
      </main>

      <LandingFooter showWordmark />
    </div>
  );
}
