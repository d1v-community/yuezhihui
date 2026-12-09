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

export function buildVerificationEmail(code: string, expiresInMinutes = 10) {
  const safeCode = escapeHtml(code);
  const digits = safeCode
    .split("")
    .map((d) => `<span style="display:inline-block;padding:0 4px;">${d}</span>`)
    .join("");
  const year = new Date().getFullYear();

  const html = `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="color-scheme" content="light">
<meta name="supported-color-schemes" content="light">
<title>FlowSense · 月知会</title>
</head>
<body style="margin:0;padding:0;background-color:${BRAND.paper};-webkit-text-size-adjust:100%;">
<div style="display:none;max-height:0;overflow:hidden;opacity:0;color:${BRAND.paper};">Your FlowSense code is ${safeCode} · 你的月知会验证码是 ${safeCode}</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:${BRAND.paper};">
  <tr>
    <td align="center" style="padding:40px 16px;">
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="max-width:520px;">
        <tr>
          <td align="center" style="padding:0 0 24px 0;font-family:${SERIF};font-size:20px;line-height:1;color:${BRAND.ink};letter-spacing:0.2px;">
            <span style="color:${BRAND.wine};">&#9679;</span>&nbsp; FlowSense <span style="color:${BRAND.rose};">·</span> <span style="color:${BRAND.muted};letter-spacing:2px;font-size:17px;">月知会</span>
          </td>
        </tr>
        <tr>
          <td style="background-color:#FFFFFF;border:1px solid ${BRAND.line};border-radius:20px;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="height:4px;line-height:4px;font-size:0;background-color:${BRAND.wine};border-radius:20px 20px 0 0;">&nbsp;</td>
              </tr>
              <tr>
                <td style="padding:36px 36px 8px 36px;font-family:${SANS};">
                  <p style="margin:0 0 6px 0;font-size:12px;letter-spacing:2px;text-transform:uppercase;color:${BRAND.wine};">Sign-in code · 登录验证码</p>
                  <h1 style="margin:0 0 14px 0;font-family:${SERIF};font-size:26px;line-height:1.3;font-weight:normal;color:${BRAND.ink};">Here is your verification code</h1>
                  <p style="margin:0;font-size:15px;line-height:1.7;color:${BRAND.muted};">Enter this code on the FlowSense sign-in page to continue.<br>请在月知会登录页输入以下验证码继续。</p>
                </td>
              </tr>
              <tr>
                <td style="padding:24px 36px;">
                  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:${BRAND.blush};border-radius:14px;">
                    <tr>
                      <td align="center" style="padding:26px 12px;font-family:'SF Mono',Menlo,Consolas,'Courier New',monospace;font-size:34px;line-height:1;font-weight:bold;letter-spacing:6px;color:${BRAND.wineDeep};">${digits}</td>
                    </tr>
                  </table>
                </td>
              </tr>
              <tr>
                <td style="padding:0 36px 8px 36px;font-family:${SANS};font-size:14px;line-height:1.7;color:${BRAND.ink};">
                  This code expires in <strong>${expiresInMinutes} minutes</strong> and can be used once.<br>
                  验证码 <strong>${expiresInMinutes} 分钟</strong>内有效，仅可使用一次。
                </td>
              </tr>
              <tr>
                <td style="padding:20px 36px 36px 36px;">
                  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-top:1px solid ${BRAND.line};">
                    <tr>
                      <td style="padding-top:18px;font-family:${SANS};font-size:13px;line-height:1.7;color:${BRAND.muted};">
                        If you didn't request this code, you can ignore this email. Your account stays safe. Never share this code with anyone.<br>
                        如果这不是你本人的操作，请忽略这封邮件，你的账户不会受到影响。请勿将验证码告诉任何人。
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
            <span style="font-family:${SERIF};font-size:13px;color:${BRAND.ink};">FlowSense · 月知会</span><br>
            This is an automated message. Please do not reply. · 此邮件由系统自动发送，请勿回复。<br>
            &copy; ${year} FlowSense
          </td>
        </tr>
      </table>
    </td>
  </tr>
</table>
</body>
</html>`;

  const text = [
    "FlowSense · 月知会",
    "",
    `Your verification code: ${code}`,
    `你的验证码：${code}`,
    "",
    `This code expires in ${expiresInMinutes} minutes and can be used once.`,
    `验证码 ${expiresInMinutes} 分钟内有效，仅可使用一次。`,
    "",
    "If you didn't request this code, you can ignore this email. Never share this code with anyone.",
    "如果这不是你本人的操作，请忽略这封邮件。请勿将验证码告诉任何人。",
    "",
    "This is an automated message. Please do not reply.",
  ].join("\n");

  return { html, text };
}
