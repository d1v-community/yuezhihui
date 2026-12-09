import { json, redirect, type ActionFunctionArgs, type LoaderFunctionArgs, type MetaFunction } from "@remix-run/node";
import { Form, Link, useFetcher, useLoaderData, useNavigation, useSearchParams } from "@remix-run/react";
import { and, desc, eq, ilike, or, sql, type SQL } from "drizzle-orm";
import { LandingFooter } from "~/components/landing/LandingFooter";
import { db } from "~/db/db.server";
import { feedback, users } from "~/db/schema";
import { useI18n } from "~/i18n/I18nProvider";
import { getMetaI18n, pageTitle } from "~/i18n/meta";
import type { MessageKey } from "~/i18n/types";
import { getUserFromRequest, isAdmin } from "~/utils/auth.server";

const PAGE_SIZE = 30;
const STATUSES = ["open", "done", "all"] as const;
type StatusFilter = (typeof STATUSES)[number];

export const meta: MetaFunction = ({ matches }) => {
  const { t } = getMetaI18n(matches);
  return [{ title: pageTitle(t, t("admin.meta.title")) }, { name: "robots", content: "noindex" }];
};

export async function loader({ request }: LoaderFunctionArgs) {
  const user = await getUserFromRequest(request);
  if (!user) throw redirect("/login");
  if (!isAdmin(user)) return json({ forbidden: true as const });

  const url = new URL(request.url);
  const statusParam = url.searchParams.get("status");
  const status: StatusFilter = STATUSES.includes(statusParam as StatusFilter) ? (statusParam as StatusFilter) : "open";
  const q = (url.searchParams.get("q") ?? "").trim().slice(0, 100);
  const page = Math.max(1, Number.parseInt(url.searchParams.get("page") ?? "1", 10) || 1);

  const filters: SQL[] = [];
  if (status !== "all") filters.push(eq(feedback.status, status));
  if (q) {
    const like = `%${q.replace(/[%_\\]/g, (m) => `\\${m}`)}%`;
    const match = or(ilike(feedback.content, like), ilike(feedback.contact, like), ilike(users.email, like));
    if (match) filters.push(match);
  }
  const where = filters.length ? and(...filters) : undefined;

  const [rows, [{ total }], [counts]] = await Promise.all([
    db
      .select({
        id: feedback.id,
        typeIndex: feedback.typeIndex,
        content: feedback.content,
        contact: feedback.contact,
        meta: feedback.meta,
        status: feedback.status,
        createdAt: feedback.createdAt,
        email: users.email,
        displayName: users.displayName,
      })
      .from(feedback)
      .leftJoin(users, eq(users.id, feedback.userId))
      .where(where)
      .orderBy(desc(feedback.createdAt))
      .limit(PAGE_SIZE)
      .offset((page - 1) * PAGE_SIZE),
    db
      .select({ total: sql<number>`count(*)::int` })
      .from(feedback)
      .leftJoin(users, eq(users.id, feedback.userId))
      .where(where),
    db
      .select({
        all: sql<number>`count(*)::int`,
        open: sql<number>`count(*) filter (where ${feedback.status} = 'open')::int`,
      })
      .from(feedback),
  ]);

  return json({
    forbidden: false as const,
    items: rows.map((r) => ({
      ...r,
      createdAt: r.createdAt.toISOString(),
      platform: typeof (r.meta as { platform?: unknown } | null)?.platform === "string" ? String((r.meta as { platform: string }).platform) : null,
    })),
    total,
    counts,
    status,
    q,
    page,
    pages: Math.max(1, Math.ceil(total / PAGE_SIZE)),
  });
}

export async function action({ request }: ActionFunctionArgs) {
  const user = await getUserFromRequest(request);
  if (!isAdmin(user)) return json({ ok: false }, { status: 403 });
  const form = await request.formData();
  const id = String(form.get("id") ?? "");
  const status = form.get("status") === "done" ? "done" : "open";
  if (!id) return json({ ok: false }, { status: 400 });
  await db.update(feedback).set({ status }).where(eq(feedback.id, id));
  return json({ ok: true });
}

function Forbidden() {
  const { t } = useI18n();
  return (
    <div className="flex min-h-screen items-center justify-center bg-brand-paper px-6 text-center text-brand-ink">
      <div className="max-w-md">
        <h1 className="font-display text-3xl">{t("admin.forbidden.title")}</h1>
        <p className="mt-3 text-sm leading-relaxed text-brand-muted">{t("admin.forbidden.body")}</p>
        <Link to="/" className="lp-cta mt-8 inline-flex rounded-full bg-brand-ink px-6 py-3 text-sm font-medium text-white">
          {t("admin.forbidden.home")}
        </Link>
      </div>
    </div>
  );
}

type Item = Extract<ReturnType<typeof useLoaderData<typeof loader>>, { forbidden: false }>["items"][number];

function FeedbackRow({ item }: { item: Item }) {
  const { t, locale } = useI18n();
  const fetcher = useFetcher<typeof action>();
  const pendingStatus = fetcher.formData?.get("status");
  const status = typeof pendingStatus === "string" ? pendingStatus : item.status;
  const done = status === "done";
  const typeKey = `admin.type.${Math.min(Math.max(item.typeIndex, 0), 4)}` as MessageKey;

  return (
    <li className={["grid gap-4 py-7 md:grid-cols-[11rem_1fr_auto] md:gap-8", done ? "opacity-55" : ""].join(" ")}>
      <div className="text-sm">
        <div className="font-medium text-brand-ink">{item.displayName || item.email || "—"}</div>
        {item.displayName && item.email ? <div className="mt-0.5 break-all text-xs text-brand-muted">{item.email}</div> : null}
        <div className="mt-2 text-xs text-brand-muted">
          {new Intl.DateTimeFormat(locale, { dateStyle: "medium", timeStyle: "short" }).format(new Date(item.createdAt))}
        </div>
      </div>
      <div className="min-w-0">
        <div className="flex flex-wrap items-center gap-2 text-xs">
          <span className="rounded-full bg-brand-wine/[0.08] px-2.5 py-1 font-medium text-brand-wine-deep">{t(typeKey)}</span>
          {item.platform ? (
            <span className="rounded-full border border-brand-ink/10 px-2.5 py-1 text-brand-muted">
              {t("admin.platform")} · {item.platform}
            </span>
          ) : null}
        </div>
        <p className="mt-3 whitespace-pre-wrap break-words text-[15px] leading-relaxed text-brand-ink">{item.content}</p>
        {item.contact ? (
          <p className="mt-3 text-sm text-brand-muted">
            {t("admin.contact")}：<span className="select-all text-brand-ink">{item.contact}</span>
          </p>
        ) : null}
      </div>
      <fetcher.Form method="post" className="md:pt-1">
        <input type="hidden" name="id" value={item.id} />
        <input type="hidden" name="status" value={done ? "open" : "done"} />
        <button
          type="submit"
          className={[
            "whitespace-nowrap rounded-full px-4 py-2 text-sm font-medium transition-colors",
            done ? "border border-brand-ink/10 text-brand-muted hover:text-brand-ink" : "bg-brand-ink text-white hover:bg-brand-wine-deep",
          ].join(" ")}
        >
          {done ? t("admin.reopen") : t("admin.markDone")}
        </button>
      </fetcher.Form>
    </li>
  );
}

export default function AdminPage() {
  const data = useLoaderData<typeof loader>();
  const { t } = useI18n();
  const [params] = useSearchParams();
  const navigation = useNavigation();
  if (data.forbidden) return <Forbidden />;

  const link = (patch: Record<string, string | number | null>) => {
    const next = new URLSearchParams(params);
    for (const [k, v] of Object.entries(patch)) {
      if (v === null || v === "") next.delete(k);
      else next.set(k, String(v));
    }
    const s = next.toString();
    return s ? `?${s}` : "?";
  };

  return (
    <div className="flex min-h-screen flex-col bg-brand-paper text-brand-ink">
      <header className="border-b border-brand-ink/[0.06]">
        <div className="mx-auto flex max-w-5xl items-center justify-between px-5 py-4 md:px-8">
          <Link to="/" className="font-display text-lg">
            {t("app.title")}
          </Link>
          <Link to="/account" className="text-sm text-brand-muted transition-colors hover:text-brand-ink">
            {t("nav.account")}
          </Link>
        </div>
      </header>

      <main className="mx-auto w-full max-w-5xl flex-1 px-5 py-12 md:px-8 md:py-16">
        <div className="text-xs font-medium uppercase tracking-[0.18em] text-brand-muted">{t("admin.eyebrow")}</div>
        <h1 className="mt-3 font-display text-4xl tracking-tight md:text-5xl">{t("admin.title")}</h1>
        <p className="mt-3 text-sm text-brand-muted">{t("admin.summary", { open: data.counts.open, total: data.counts.all })}</p>

        <div className="mt-10 flex flex-col gap-4 border-b border-brand-ink/10 pb-5 md:flex-row md:items-center md:justify-between">
          <nav className="flex gap-1 rounded-full bg-brand-ink/[0.04] p-1 text-sm">
            {STATUSES.map((s) => (
              <Link
                key={s}
                to={link({ status: s, page: null })}
                preventScrollReset
                className={[
                  "rounded-full px-4 py-1.5 transition-colors",
                  data.status === s ? "bg-white font-medium text-brand-ink shadow-sm" : "text-brand-muted hover:text-brand-ink",
                ].join(" ")}
              >
                {t(`admin.filter.${s}` as MessageKey)}
              </Link>
            ))}
          </nav>
          <Form method="get" className="w-full md:w-80">
            <input type="hidden" name="status" value={data.status} />
            <input
              type="search"
              name="q"
              defaultValue={data.q}
              placeholder={t("admin.search")}
              className="w-full rounded-full border border-brand-ink/10 bg-white px-4 py-2 text-sm placeholder:text-brand-muted/70 focus:border-brand-wine/40 focus:outline-none focus:ring-4 focus:ring-brand-wine/10"
            />
          </Form>
        </div>

        <div className={navigation.state === "loading" ? "opacity-60 transition-opacity" : "transition-opacity"}>
          {data.items.length === 0 ? (
            <p className="py-20 text-center text-sm text-brand-muted">{t("admin.empty")}</p>
          ) : (
            <ul className="divide-y divide-brand-ink/[0.07]">
              {data.items.map((item) => (
                <FeedbackRow key={item.id} item={item} />
              ))}
            </ul>
          )}
        </div>

        {data.pages > 1 ? (
          <div className="mt-8 flex items-center justify-between text-sm">
            {data.page > 1 ? (
              <Link to={link({ page: data.page - 1 })} className="text-brand-muted hover:text-brand-ink">
                ← {t("admin.prev")}
              </Link>
            ) : (
              <span />
            )}
            <span className="text-brand-muted">{t("admin.page", { page: data.page, pages: data.pages })}</span>
            {data.page < data.pages ? (
              <Link to={link({ page: data.page + 1 })} className="text-brand-muted hover:text-brand-ink">
                {t("admin.next")} →
              </Link>
            ) : (
              <span />
            )}
          </div>
        ) : null}
      </main>

      <LandingFooter />
    </div>
  );
}
