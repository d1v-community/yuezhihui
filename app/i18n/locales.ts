export type TextDirection = "ltr" | "rtl";

export const LOCALES = [
  { code: "en", nativeName: "English", dir: "ltr" },
  { code: "zh-CN", nativeName: "简体中文", dir: "ltr" },
  { code: "zh-TW", nativeName: "繁體中文", dir: "ltr" },
  { code: "es", nativeName: "Español", dir: "ltr" },
  { code: "pt", nativeName: "Português", dir: "ltr" },
  { code: "fr", nativeName: "Français", dir: "ltr" },
  { code: "de", nativeName: "Deutsch", dir: "ltr" },
  { code: "ja", nativeName: "日本語", dir: "ltr" },
  { code: "ko", nativeName: "한국어", dir: "ltr" },
  { code: "ru", nativeName: "Русский", dir: "ltr" },
  { code: "ar", nativeName: "العربية", dir: "rtl" },
  { code: "hi", nativeName: "हिन्दी", dir: "ltr" },
  { code: "bn", nativeName: "বাংলা", dir: "ltr" },
  { code: "ur", nativeName: "اردو", dir: "rtl" },
  { code: "id", nativeName: "Bahasa Indonesia", dir: "ltr" },
  { code: "ms", nativeName: "Bahasa Melayu", dir: "ltr" },
  { code: "vi", nativeName: "Tiếng Việt", dir: "ltr" },
  { code: "th", nativeName: "ไทย", dir: "ltr" },
  { code: "fil", nativeName: "Filipino", dir: "ltr" },
  { code: "tr", nativeName: "Türkçe", dir: "ltr" },
  { code: "fa", nativeName: "فارسی", dir: "rtl" },
  { code: "it", nativeName: "Italiano", dir: "ltr" },
  { code: "pl", nativeName: "Polski", dir: "ltr" },
  { code: "nl", nativeName: "Nederlands", dir: "ltr" },
  { code: "uk", nativeName: "Українська", dir: "ltr" },
  { code: "sv", nativeName: "Svenska", dir: "ltr" },
  { code: "he", nativeName: "עברית", dir: "rtl" },
  { code: "ro", nativeName: "Română", dir: "ltr" },
  { code: "el", nativeName: "Ελληνικά", dir: "ltr" },
  { code: "sw", nativeName: "Kiswahili", dir: "ltr" },
] as const satisfies ReadonlyArray<{ code: string; nativeName: string; dir: TextDirection }>;

export type LocaleCode = (typeof LOCALES)[number]["code"];

export const DEFAULT_LOCALE: LocaleCode = "en";

/** Query param that switches the locale, e.g. `?lang=fr`. */
export const LOCALE_QUERY_PARAM = "lang";
/** Cookie that remembers the chosen locale. */
export const LOCALE_COOKIE = "fs_lang";

/**
 * True when two URLs differ only by the `?lang=` param. Page loaders don't
 * depend on the locale (only the root loader does), so they can skip
 * revalidation and the language switch stays instant.
 */
export function isLocaleOnlyChange(current: URL, next: URL): boolean {
  if (current.pathname !== next.pathname) return false;
  const a = new URLSearchParams(current.search);
  const b = new URLSearchParams(next.search);
  if (a.get(LOCALE_QUERY_PARAM) === b.get(LOCALE_QUERY_PARAM)) return false;
  a.delete(LOCALE_QUERY_PARAM);
  b.delete(LOCALE_QUERY_PARAM);
  a.sort();
  b.sort();
  return a.toString() === b.toString();
}

const BY_LOWER_CODE = new Map<string, LocaleCode>(LOCALES.map((l) => [l.code.toLowerCase(), l.code]));

/** Legacy / alternative primary language subtags mapped to supported locales. */
const PRIMARY_ALIASES: Record<string, LocaleCode> = {
  iw: "he",
  tl: "fil",
  in: "id",
  zsm: "ms",
  zlm: "ms",
  pes: "fa",
  prs: "fa",
  swh: "sw",
  arb: "ar",
  mo: "ro",
};

export function isLocale(value: unknown): value is LocaleCode {
  return typeof value === "string" && LOCALES.some((l) => l.code === value);
}

export function getLocaleDir(locale: LocaleCode): TextDirection {
  return LOCALES.find((l) => l.code === locale)?.dir ?? "ltr";
}

/**
 * Map an arbitrary BCP-47-ish language tag (e.g. `zh-Hant-HK`, `pt_BR`, `iw`)
 * to one of the supported locale codes. Returns `null` when unsupported.
 */
export function resolveLocale(input: string | null | undefined): LocaleCode | null {
  if (!input) return null;
  const tag = input.trim().replace(/_/g, "-").toLowerCase();
  if (!tag || tag === "*") return null;

  const exact = BY_LOWER_CODE.get(tag);
  if (exact) return exact;

  const parts = tag.split("-").filter(Boolean);
  const primary = parts[0];
  if (!primary) return null;

  if (primary === "zh" || primary === "cmn" || primary === "yue") {
    const subtags = parts.slice(1);
    if (subtags.includes("hant") || subtags.some((s) => s === "tw" || s === "hk" || s === "mo")) {
      return "zh-TW";
    }
    if (subtags.includes("hans")) return "zh-CN";
    return primary === "yue" ? "zh-TW" : "zh-CN";
  }

  const alias = PRIMARY_ALIASES[primary];
  if (alias) return alias;

  return BY_LOWER_CODE.get(primary) ?? null;
}
