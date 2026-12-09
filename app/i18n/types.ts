import type en from "./messages/en";
import type { LocaleCode, TextDirection } from "./locales";

export type MessageKey = keyof typeof en;
export type Messages = Record<MessageKey, string>;
export type MessageVars = Record<string, string | number>;

/** Shape returned by the root loader and consumed by `I18nProvider`. */
export type I18nData = {
  locale: LocaleCode;
  dir: TextDirection;
  messages: Messages;
};
