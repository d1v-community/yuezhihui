import type { ActionFunctionArgs } from "@remix-run/node";
import { z } from "zod";
import { generateVerificationCode, sendVerificationEmail } from "~/services/verification.server";
import { isProd } from "~/utils/env.server";
import { detectLocale } from "~/i18n/i18n.server";
import { resolveLocale } from "~/i18n/locales";

const requestSchema = z.object({
  email: z.string().email(),
  /** Optional UI language (BCP-47); falls back to the `fs_lang` cookie / Accept-Language. */
  locale: z.string().max(35).optional(),
});

export async function action({ request }: ActionFunctionArgs) {
  try {
    const body = await request.json();
    const { email, locale: requested } = requestSchema.parse(body);
    const locale = resolveLocale(requested) ?? detectLocale(request).locale;

    const code = await generateVerificationCode(email);

    if (isProd) {
      await sendVerificationEmail(email, code, locale);
      return Response.json(
        { success: true, message: "Verification code sent" },
        { status: 200 }
      );
    } else {
      // In development, don't actually send email; return the code for UI hint
      console.log(`[DEV] Verification code for ${email}: ${code}`);
      return Response.json(
        { success: true, message: "Verification code generated", dev: true, code },
        { status: 200 }
      );
    }
  } catch (error) {
    console.error("Send code error:", error);

    if (error instanceof z.ZodError) {
      return Response.json(
        { success: false, error: "Invalid email format" },
        { status: 400 }
      );
    }

    return Response.json(
      { success: false, error: "Failed to send verification code" },
      { status: 500 }
    );
  }
}
