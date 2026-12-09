import type { LoaderFunctionArgs, MetaFunction } from "@remix-run/node";
import { json } from "@remix-run/node";
import { useLoaderData } from "@remix-run/react";
import { z } from "zod";
import { useI18n } from "~/i18n/I18nProvider";
import { getMetaI18n } from "~/i18n/meta";
import { getShareByCode } from "~/services/share.server";

const paramsSchema = z.object({ code: z.string().length(32) });

export const meta: MetaFunction<typeof loader> = ({ data, matches }) => {
  const { t } = getMetaI18n(matches);
  const title = data?.type === "period" ? t("share.meta.period") : t("share.meta.overview");
  return [{ title }];
};

export async function loader({ params }: LoaderFunctionArgs) {
  const p = paramsSchema.parse({ code: params.code });
  const data = await getShareByCode(p.code);
  return json(data);
}

function formatDateLike(v: any, locale: string): string {
  const s = String(v ?? "");
  if (!s) return "";
  const date = new Date(s);
  if (Number.isNaN(date.getTime())) return s.replace("T", " ").replace("Z", "").slice(0, 19);
  // Fixed UTC time zone keeps SSR and hydration output identical.
  return new Intl.DateTimeFormat(locale, { dateStyle: "medium", timeStyle: "medium", timeZone: "UTC" }).format(date);
}

export default function SharePage() {
  const share = useLoaderData<typeof loader>() as any;
  const data = share?.data as any;
  const { t, locale } = useI18n();

  const title = share?.type === "period" ? t("share.title.period") : t("share.title.overview");
  const owner = share?.owner?.nickname ? t("share.owner", { name: share.owner.nickname }) : t("share.ownerFallback");
  const createdAt = formatDateLike(share?.createdAt, locale);
  const expireAt = share?.expireAt ? formatDateLike(share.expireAt, locale) : null;

  const isOverview = share?.type === "overview";
  const isPeriod = share?.type === "period";

  const copyLink = async () => {
    const url = typeof window !== "undefined" ? window.location.href : "";
    try {
      await navigator.clipboard.writeText(url);
      alert(t("share.copied"));
    } catch {
      // Fallback: select + copy
      const input = document.createElement("input");
      input.value = url;
      document.body.appendChild(input);
      input.select();
      document.execCommand("copy");
      document.body.removeChild(input);
      alert(t("share.copied"));
    }
  };

  return (
    <main className="min-h-screen bg-neutral-50 text-neutral-900">
      <div className="mx-auto max-w-xl px-4 py-10">
        <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
          <div className="flex items-start justify-between gap-3">
            <div>
              <h1 className="text-lg font-bold tracking-tight">{title}</h1>
              <p className="mt-1 text-sm text-neutral-600">{owner}</p>
              <p className="mt-2 text-xs text-neutral-500">
                {t("share.createdAt", { date: createdAt || t("share.unknown") })}
                {expireAt ? ` · ${t("share.expiresAt", { date: expireAt })}` : ""}
              </p>
            </div>
            <button
              type="button"
              onClick={() => void copyLink()}
              className="shrink-0 rounded-xl border border-neutral-200 bg-white px-3 py-2 text-sm font-semibold text-neutral-800 hover:bg-neutral-50"
            >
              {t("share.copyLink")}
            </button>
          </div>
        </div>

        {isOverview ? (
          <div className="mt-4 space-y-4">
            <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
              <div className="flex items-baseline justify-between gap-3">
                <div className="text-sm font-semibold text-neutral-700">{t("share.healthScore")}</div>
                <div className="text-3xl font-black tracking-tight">{Number(data?.healthScore ?? 0)}</div>
              </div>
              <div className="mt-3 grid grid-cols-3 gap-2">
                <div className="rounded-xl border border-neutral-200 bg-neutral-50 p-3">
                  <div className="text-xs text-neutral-500">{t("share.trend")}</div>
                  <div className="mt-1 text-sm font-semibold">{data?.trend?.status ?? "-"}</div>
                </div>
                <div className="rounded-xl border border-neutral-200 bg-neutral-50 p-3">
                  <div className="text-xs text-neutral-500">{t("share.regularity")}</div>
                  <div className="mt-1 text-sm font-semibold">{data?.regularity?.status ?? "-"}</div>
                </div>
                <div className="rounded-xl border border-neutral-200 bg-neutral-50 p-3">
                  <div className="text-xs text-neutral-500">{t("share.cycleCount")}</div>
                  <div className="mt-1 text-sm font-semibold">{Number(data?.cycleCount ?? 0)}</div>
                </div>
              </div>
            </div>

            <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
              <div className="text-sm font-semibold text-neutral-700">{t("share.risks")}</div>
              {Array.isArray(data?.risks) && data.risks.length ? (
                <div className="mt-3 space-y-3">
                  {data.risks.slice(0, 8).map((r: any) => (
                    <div key={String(r.title) + String(r.level)} className="rounded-xl border border-neutral-200 bg-neutral-50 p-3">
                      <div className="flex items-center justify-between gap-3">
                        <div className="text-sm font-semibold">{r.title}</div>
                        <div className="rounded-full border border-neutral-300 px-2 py-0.5 text-xs text-neutral-700">
                          {r.level}
                        </div>
                      </div>
                      <div className="mt-1 text-xs text-neutral-600">{r.triggerText}</div>
                      {r.url ? (
                        <div className="mt-2 text-xs text-neutral-500">
                          {t("share.riskLink")}<code className="break-all">{r.url}</code>
                        </div>
                      ) : null}
                    </div>
                  ))}
                </div>
              ) : (
                <p className="mt-2 text-sm text-neutral-600">{t("share.noRisks")}</p>
              )}
            </div>
          </div>
        ) : null}

        {isPeriod ? (
          <div className="mt-4 space-y-4">
            <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
              <div className="text-sm font-semibold text-neutral-700">{t("share.cycle")}</div>
              <div className="mt-2 text-sm text-neutral-700">
                {t("share.cycleSummary", {
                  start: data?.cycle?.startDate ?? "",
                  end: data?.cycle?.endDate ?? "",
                  days: data?.cycle?.daysCount ?? "",
                  volume: data?.cycle?.totalVolumeMl ?? "",
                })}
              </div>
              <div className="mt-3 flex flex-wrap gap-2 text-xs">
                {data?.cycle?.level?.status ? (
                  <span className="rounded-full border border-neutral-300 bg-neutral-50 px-2 py-0.5">{data.cycle.level.status}</span>
                ) : null}
                {data?.cycle?.distribution?.status ? (
                  <span className="rounded-full border border-neutral-300 bg-neutral-50 px-2 py-0.5">{t("share.tag.distribution", { status: data.cycle.distribution.status })}</span>
                ) : null}
                {data?.cycle?.color?.status ? (
                  <span className="rounded-full border border-neutral-300 bg-neutral-50 px-2 py-0.5">{t("share.tag.color", { status: data.cycle.color.status })}</span>
                ) : null}
                {data?.cycle?.clot?.status ? (
                  <span className="rounded-full border border-neutral-300 bg-neutral-50 px-2 py-0.5">{t("share.tag.clot", { status: data.cycle.clot.status })}</span>
                ) : null}
              </div>
            </div>

            <div className="rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
              <div className="text-sm font-semibold text-neutral-700">{t("share.dailyDetails")}</div>
              {Array.isArray(data?.days) && data.days.length ? (
                <div className="mt-3 space-y-3">
                  {data.days.map((d: any) => (
                    <div key={String(d.date)} className="rounded-xl border border-neutral-200 bg-neutral-50 p-3">
                      <div className="flex items-baseline justify-between gap-3">
                        <div className="text-sm font-semibold">D{d.dayIndex} · {d.date}</div>
                        <div className="text-sm font-semibold">{d.totalVolumeMl}mL</div>
                      </div>
                      <div className="mt-1 text-xs text-neutral-600">
                        {t("share.dayDetail", { color: d.dayColor || t("share.notRecorded"), clot: d.clotLevel ?? "" })}
                        {Array.isArray(d.symptoms) && d.symptoms.length
                          ? t("share.daySymptoms", { symptoms: d.symptoms.join(t("share.listSeparator")) })
                          : ""}
                      </div>
                    </div>
                  ))}
                </div>
              ) : (
                <p className="mt-2 text-sm text-neutral-600">{t("share.noDays")}</p>
              )}
            </div>
          </div>
        ) : null}

        {!isOverview && !isPeriod ? (
          <div className="mt-4 rounded-2xl border border-neutral-200 bg-white p-5 shadow-sm">
            <p className="text-sm text-neutral-600">{t("share.unsupported")}</p>
          </div>
        ) : null}
      </div>
    </main>
  );
}

