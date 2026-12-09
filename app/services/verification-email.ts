import { getMessages } from "~/i18n/i18n.server";
import { getLocaleDir, type LocaleCode } from "~/i18n/locales";
import type { MessageKey } from "~/i18n/types";

/**
 * Verification-code email: table layout and inline styles only, so it renders the same
 * in Gmail, Outlook and Apple Mail. Colors follow the web/iOS brand palette.
 */

const BRAND = {
  wine: "#8C3B4D",
  wineDeep: "#5F2632",
  rose: "#D59A91",
  blush: "#F1DDD5",
  paper: "#FAF6F2",
  ink: "#241C1F",
  muted: "#7A6F68",
  line: "#EADFD8",
};

const SERIF = "'Iowan Old Style','Palatino Linotype',Palatino,'Songti SC','Noto Serif SC',Georgia,serif";
const SANS =
  "-apple-system,BlinkMacSystemFont,'Segoe UI','PingFang SC','Hiragino Sans GB','Microsoft YaHei',Helvetica,Arial,sans-serif";


function escapeHtml(value: string) {
  return value.replace(/[&<>"']/g, (ch) => `&#${ch.charCodeAt(0)};`);
}

const BRAND_LOCAL_NAME: Partial<Record<LocaleCode, string>> = { "zh-CN": "月知会", "zh-TW": "月知會" };

function fill(template: string, vars: Record<string, string | number>) {
  return template.replace(/\{(\w+)\}/g, (m, k: string) => (k in vars ? String(vars[k]) : m));
}

/** Localized verification email (subject, HTML and plain text) for `locale`. */
export function buildVerificationEmail(code: string, expiresInMinutes = 10, locale: LocaleCode = "en") {
  const messages = getMessages(locale);
  const vars = { code, minutes: expiresInMinutes };
  const tr = (key: MessageKey) => fill(messages[key], vars);
  const h = (key: MessageKey) => escapeHtml(tr(key));
  const dir = getLocaleDir(locale);
  const align = dir === "rtl" ? "right" : "left";
  // The Chinese name only appears for Chinese readers; everyone else sees "FlowSense".
  const localName = BRAND_LOCAL_NAME[locale];
  const brand = localName ? `FlowSense · ${localName}` : "FlowSense";
  const safeCode = escapeHtml(code);
  const digits = safeCode
    .split("")
    .map((d) => `<span style="display:inline-block;padding:0 4px;">${d}</span>`)
    .join("");
  const year = new Date().getFullYear();

  const html = `<!DOCTYPE html>
<html lang="${locale}" dir="${dir}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="color-scheme" content="light">
<meta name="supported-color-schemes" content="light">
<title>${brand}</title>
</head>
<body style="margin:0;padding:0;background-color:${BRAND.paper};-webkit-text-size-adjust:100%;">
<div style="display:none;max-height:0;overflow:hidden;opacity:0;color:${BRAND.paper};">${h("email.code.preheader")}</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:${BRAND.paper};">
  <tr>
    <td align="center" style="padding:40px 16px;">
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="max-width:520px;">
        <tr>
          <td align="center" style="padding:0 0 24px 0;font-family:${SERIF};font-size:20px;line-height:1;color:${BRAND.ink};letter-spacing:0.2px;">
            <span dir="ltr"><span style="color:${BRAND.wine};">&#9679;</span>&nbsp; FlowSense${localName ? ` <span style="color:${BRAND.rose};">·</span> <span style="color:${BRAND.muted};letter-spacing:2px;font-size:17px;">${localName}</span>` : ""}</span>
          </td>
        </tr>
        <tr>
          <td style="background-color:#FFFFFF;border:1px solid ${BRAND.line};border-radius:20px;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="height:4px;line-height:4px;font-size:0;background-color:${BRAND.wine};border-radius:20px 20px 0 0;">&nbsp;</td>
              </tr>
              <tr>
                <td dir="${dir}" style="padding:36px 36px 8px 36px;font-family:${SANS};text-align:${align};">
                  <p style="margin:0 0 6px 0;font-size:12px;letter-spacing:2px;text-transform:uppercase;color:${BRAND.wine};">${h("email.code.eyebrow")}</p>
                  <h1 style="margin:0 0 14px 0;font-family:${SERIF};font-size:26px;line-height:1.3;font-weight:normal;color:${BRAND.ink};">${h("email.code.title")}</h1>
                  <p style="margin:0;font-size:15px;line-height:1.7;color:${BRAND.muted};">${h("email.code.intro")}</p>
                </td>
              </tr>
              <tr>
                <td style="padding:24px 36px;">
                  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:${BRAND.blush};border-radius:14px;">
                    <tr>
                      <td align="center" dir="ltr" style="padding:26px 12px;font-family:'SF Mono',Menlo,Consolas,'Courier New',monospace;font-size:34px;line-height:1;font-weight:bold;letter-spacing:6px;color:${BRAND.wineDeep};">${digits}</td>
                    </tr>
                  </table>
                </td>
              </tr>
              <tr>
                <td dir="${dir}" style="padding:0 36px 8px 36px;font-family:${SANS};font-size:14px;line-height:1.7;color:${BRAND.ink};text-align:${align};">
                  ${h("email.code.expiry")}
                </td>
              </tr>
              <tr>
                <td style="padding:20px 36px 36px 36px;">
                  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-top:1px solid ${BRAND.line};">
                    <tr>
                      <td dir="${dir}" style="padding-top:18px;font-family:${SANS};font-size:13px;line-height:1.7;color:${BRAND.muted};text-align:${align};">
                        ${h("email.code.security")}
                      </td>
                    </tr>
                  </table>
                </td>
              </tr>
            </table>
          </td>
        </tr>
        <tr>
          <td align="center" style="padding:24px 16px 0 16px;font-family:${SANS};font-size:12px;line-height:1.7;color:${BRAND.muted};">
            <span dir="ltr" style="font-family:${SERIF};font-size:13px;color:${BRAND.ink};">${brand}</span><br>
            ${h("email.code.automated")}<br>
            <span dir="ltr">&copy; ${year} FlowSense</span>
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>
</body>
</html>`;

  const text = [
    brand,
    "",
    tr("email.code.label"),
    "",
    tr("email.code.expiry"),
    "",
    tr("email.code.security"),
    "",
    tr("email.code.automated"),
  ].join("\n");

  return { subject: tr("email.code.subject"), html, text };
}
