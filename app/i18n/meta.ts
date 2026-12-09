import { createT, type TFunction } from "./format";
import { DEFAULT_LOCALE, type LocaleCode } from "./locales";
import type { I18nData } from "./types";

type MatchLike = { id: string; data?: unknown };

/** Read the root loader's i18n payload from route `meta` matches. */
export function getMetaI18n(matches: ReadonlyArray<MatchLike> | undefined): { t: TFunction; locale: LocaleCode } {
  const root = matches?.find((m) => m.id === "root")?.data as Partial<I18nData> | undefined;
  return { t: createT(root?.messages), locale: root?.locale ?? DEFAULT_LOCALE };
}

/** Builds "<page> · <app title>" using the localized separator. */
export function pageTitle(t: TFunction, ...parts: string[]): string {
  return [...parts, t("app.title")].join(t("common.titleSeparator"));
}
