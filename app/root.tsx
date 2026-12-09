import { json, type LoaderFunctionArgs, type MetaFunction } from "@remix-run/node";
import {
  Links,
  Meta,
  Outlet,
  Scripts,
  ScrollRestoration,
  isRouteErrorResponse,
  useRouteError,
  useRouteLoaderData,
  useRevalidator,
} from "@remix-run/react";
import { useEffect } from "react";
import favicon32Href from "~/assets/branding/favicon-32x32.png?url";
import faviconIcoHref from "~/assets/branding/favicon.ico?url";
import faviconSvgHref from "~/assets/branding/flowsense-favicon.svg?url";
import tailwindStyles from "./tailwind.css?url";
import { I18nProvider, useT } from "~/i18n/I18nProvider";
import { detectLocale, getI18nData } from "~/i18n/i18n.server";
import { DEFAULT_LOCALE } from "~/i18n/locales";
import { getMetaI18n } from "~/i18n/meta";

export const links = () => [
  { rel: "icon", href: faviconIcoHref, sizes: "any" },
  { rel: "icon", type: "image/png", href: favicon32Href, sizes: "32x32" },
  { rel: "icon", type: "image/svg+xml", href: faviconSvgHref },
  { rel: "stylesheet", href: tailwindStyles },
];

export const loader = async ({ request }: LoaderFunctionArgs) => {
  const { locale, setCookie } = detectLocale(request);
  return json(getI18nData(locale), setCookie ? { headers: { "Set-Cookie": setCookie } } : undefined);
};

export const meta: MetaFunction = ({ matches }) => {
  const { t } = getMetaI18n(matches);
  return [
    { title: t("app.title") },
    { name: "description", content: t("meta.default.description") },
  ];
};

export function Layout({ children }: { children: React.ReactNode }) {
  // Loader data may be missing when the root loader itself threw (ErrorBoundary).
  const i18n = useRouteLoaderData<typeof loader>("root");
  const locale = i18n?.locale ?? DEFAULT_LOCALE;
  const dir = i18n?.dir ?? "ltr";

  return (
    <html lang={locale} dir={dir}>
      <head>
        <meta charSet="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <Meta />
        <Links />
        <script async src="https://www.googletagmanager.com/gtag/js?id=G-ZQCCKSBC98" />
        <script
          dangerouslySetInnerHTML={{
            __html: `
              window.dataLayer = window.dataLayer || [];
              function gtag(){dataLayer.push(arguments);}
              gtag('js', new Date());
              gtag('config', 'G-ZQCCKSBC98');
            `,
          }}
        />
      </head>
      <body>
        <I18nProvider locale={locale} dir={dir} messages={i18n?.messages}>
          {children}
        </I18nProvider>
        <ScrollRestoration />
        <Scripts />
      </body>
    </html>
  );
}

export default function App() {
  const revalidator = useRevalidator();

  // If SSR didn't include auth cookie (e.g., iframe 3PC blocked)
  // but localStorage has a token, refresh route loaders with Authorization.
  useEffect(() => {
    try {
      const token = localStorage.getItem("auth-token");
      if (!token) return;
      fetch("/api/auth/me")
        .then((r) => r.ok ? r.json() : null)
        .then((d) => {
          if (d && d.authenticated) {
            revalidator.revalidate();
          }
        })
        .catch(() => {
          // noop: 静默处理网络错误
        });
    } catch {
      // noop: 静默处理访问 localStorage 失败
    }
    // run once on mount
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  return <Outlet />;
}

// Rendered inside `Layout`, which already provides <html lang dir>, <head> and the i18n context.
export function ErrorBoundary() {
  const error = useRouteError();
  const t = useT();
  const hasMessages = useRouteLoaderData<typeof loader>("root") != null;
  const genericTitle = hasMessages ? t("error.title") : "Something went wrong";
  useEffect(() => {
    document.title = isRouteErrorResponse(error)
      ? `${error.status} ${error.statusText}`
      : hasMessages
        ? t("error.pageTitle")
        : "App Error";
  }, [error, hasMessages, t]);

  if (isRouteErrorResponse(error)) {
    return (
      <>
        <h1>{error.status} {error.statusText}</h1>
        <p>{String(error.data)}</p>
      </>
    );
  }
  return (
    <>
      <h1>{genericTitle}</h1>
      <pre>{String(error)}</pre>
    </>
  );
}
