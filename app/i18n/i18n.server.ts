import en from "./messages/en";
import {
  DEFAULT_LOCALE,
  LOCALE_COOKIE,
  LOCALE_QUERY_PARAM,
  getLocaleDir,
  isLocale,
  resolveLocale,
  type LocaleCode,
} from "./locales";
import type { I18nData, MessageKey, Messages } from "./types";

/**
 * All locale files under `./messages/*.ts` are picked up automatically.
 * Adding `./messages/<code>.ts` (default export: `Partial<Messages>`) needs no registry edit.
 */
const modules = import.meta.glob<{ default: Partial<Messages> }>("./messages/*.ts", { eager: true });

const catalogs = new Map<LocaleCode, Partial<Messages>>();
for (const [path, mod] of Object.entries(modules)) {
  const code = path.replace(/^.*\/([^/]+)\.ts$/, "$1");
  if (isLocale(code) && mod?.default) catalogs.set(code, mod.default);
}

const mergedCache = new Map<LocaleCode, Messages>();

/** Active locale messages merged over English (English fills any missing keys). */
export function getMessages(locale: LocaleCode): Messages {
  const cached = mergedCache.get(locale);
  if (cached) return cached;

  const merged: Messages = { ...en };
  if (locale !== DEFAULT_LOCALE) {
    const overrides = catalogs.get(locale) ?? {};
    for (const key of Object.keys(overrides) as MessageKey[]) {
      const value = overrides[key];
      if (typeof value === "string" && value.length > 0) merged[key] = value;
    }
  }
  mergedCache.set(locale, merged);
  return merged;
}

function readCookie(header: string | null, name: string): string | null {
  if (!header) return null;
  for (const part of header.split(";")) {
    const idx = part.indexOf("=");
    if (idx === -1) continue;
    if (part.slice(0, idx).trim() !== name) continue;
    try {
      return decodeURIComponent(part.slice(idx + 1).trim());
    } catch {
      return null;
    }
  }
  return null;
}

function fromAcceptLanguage(header: string | null): LocaleCode | null {
  if (!header) return null;
  const ranked = header
    .split(",")
    .map((entry, index) => {
      const [tag = "", ...params] = entry.trim().split(";");
      const qParam = params.map((p) => p.trim()).find((p) => p.startsWith("q="));
      const q = qParam ? Number.parseFloat(qParam.slice(2)) : 1;
      return { tag: tag.trim(), q: Number.isFinite(q) ? q : 0, index };
    })
    .filter((it) => it.tag && it.q > 0)
    .sort((a, b) => b.q - a.q || a.index - b.index);

  for (const { tag } of ranked) {
    const locale = resolveLocale(tag);
    if (locale) return locale;
  }
  return null;
}

/**
 * Detect the request locale.
 * Priority: `?lang=` → `fs_lang` cookie → `Accept-Language` → `en`.
 * When `?lang=` is valid, `setCookie` holds a `Set-Cookie` value to persist the choice.
 */
export function detectLocale(request: Request): { locale: LocaleCode; setCookie: string | null } {
  const url = new URL(request.url);
  const fromQuery = resolveLocale(url.searchParams.get(LOCALE_QUERY_PARAM));
  if (fromQuery) {
    const cookie = `${LOCALE_COOKIE}=${encodeURIComponent(fromQuery)}; Path=/; Max-Age=31536000; SameSite=Lax`;
    return { locale: fromQuery, setCookie: cookie };
  }

  const fromCookie = resolveLocale(readCookie(request.headers.get("Cookie"), LOCALE_COOKIE));
  if (fromCookie) return { locale: fromCookie, setCookie: null };

  const fromHeader = fromAcceptLanguage(request.headers.get("Accept-Language"));
  return { locale: fromHeader ?? DEFAULT_LOCALE, setCookie: null };
}

export function getI18nData(locale: LocaleCode): I18nData {
  return { locale, dir: getLocaleDir(locale), messages: getMessages(locale) };
}
