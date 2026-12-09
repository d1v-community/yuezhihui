import { json, type LoaderFunctionArgs, type MetaFunction } from "@remix-run/node";
import { useLoaderData } from "@remix-run/react";
import { getUserFromRequest } from "~/utils/auth.server";
import { getEnvWarningMessage } from "~/utils/env.server";
import { getWikiNav, getWikiContent } from "~/utils/wiki.server";
import { WikiShell } from "~/components/wiki/WikiShell";
import { WikiLayout } from "~/components/wiki/WikiLayout";
import { getMetaI18n, pageTitle } from "~/i18n/meta";

export const meta: MetaFunction<typeof loader> = ({ data, matches }) => {
  const { t } = getMetaI18n(matches);
  const title = data?.page?.title ? pageTitle(t, data.page.title, t("nav.wiki")) : pageTitle(t, t("nav.wiki"));
  return [
    { title },
    { name: "description", content: t("wiki.meta.description") },
  ];
};

export async function loader({ request, params }: LoaderFunctionArgs) {
  const user = await getUserFromRequest(request);
  const envWarning = getEnvWarningMessage();

  const routePathRaw = params["*"] ?? "";
  const routePath = routePathRaw.replace(/^\/+|\/+$/g, "");
  if (!routePath) {
    // `/wiki/` should be handled by `app/routes/wiki.tsx`
    throw new Response("Not Found", { status: 404 });
  }

  const nav = await getWikiNav();
  const page = await getWikiContent(routePath);
  if (!page) throw new Response("Not Found", { status: 404 });

  return json({ user, envWarning, nav: nav.nav, page, routePath });
}

export default function WikiSplatRoute() {
  const { user, envWarning, nav, page, routePath } = useLoaderData<typeof loader>();

  return (
    <WikiShell user={user} envWarning={envWarning}>
      <WikiLayout nav={nav} routePath={routePath} title={page.title} html={page.html} />
    </WikiShell>
  );
}
