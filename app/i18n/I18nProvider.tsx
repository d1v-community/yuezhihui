import { createContext, useContext, useMemo } from "react";
import { createT, type TFunction } from "./format";
import { DEFAULT_LOCALE, type LocaleCode, type TextDirection } from "./locales";
import type { MessageKey } from "./types";

type I18nContextValue = {
  locale: LocaleCode;
  dir: TextDirection;
  t: TFunction;
};

const I18nContext = createContext<I18nContextValue>({
  locale: DEFAULT_LOCALE,
  dir: "ltr",
  t: createT(null),
});

interface I18nProviderProps {
  locale: LocaleCode;
  dir: TextDirection;
  messages: Partial<Record<MessageKey, string>> | null | undefined;
  children: React.ReactNode;
}

export function I18nProvider({ locale, dir, messages, children }: I18nProviderProps) {
  const value = useMemo(() => ({ locale, dir, t: createT(messages) }), [locale, dir, messages]);
  return <I18nContext.Provider value={value}>{children}</I18nContext.Provider>;
}

/** Returns `t(key, vars?)`. Missing keys render the key itself. */
export function useT(): TFunction {
  return useContext(I18nContext).t;
}

export function useLocale(): LocaleCode {
  return useContext(I18nContext).locale;
}

export function useI18n(): I18nContextValue {
  return useContext(I18nContext);
}
