import type { MessageKey, MessageVars } from "./types";

/** Replace `{name}` placeholders. Unknown placeholders are left untouched. */
export function interpolate(template: string, vars?: MessageVars): string {
  if (!vars) return template;
  return template.replace(/\{(\w+)\}/g, (match, name: string) =>
    Object.prototype.hasOwnProperty.call(vars, name) ? String(vars[name]) : match,
  );
}

export type TFunction = (key: MessageKey, vars?: MessageVars) => string;

export function createT(messages: Partial<Record<MessageKey, string>> | null | undefined): TFunction {
  return (key, vars) => interpolate(messages?.[key] ?? key, vars);
}
