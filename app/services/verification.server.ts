import { Resend } from "resend";
import { db } from "~/db/db.server";
import { verificationCodes, users } from "~/db/schema";
import { eq, and, gt, isNull } from "drizzle-orm";
import { env } from "~/utils/env.server";
import { randomUUID } from "crypto";
import { buildVerificationEmail } from "~/services/verification-email";
import type { LocaleCode } from "~/i18n/locales";

const resend = env.RESEND_API_KEY ? new Resend(env.RESEND_API_KEY) : null;

export async function generateVerificationCode(email: string) {
  // Generate 6-digit code
  const code = Math.floor(100000 + Math.random() * 900000).toString();

  // Delete any existing unused codes for this email
  await db
    .delete(verificationCodes)
    .where(
      and(
        eq(verificationCodes.email, email),
        eq(verificationCodes.purpose, "login"),
        eq(verificationCodes.used, "false")
      )
    );

  // Create new verification code with 10-minute expiry
  const expiresAt = new Date(Date.now() + 10 * 60 * 1000);

  await db.insert(verificationCodes).values({
    id: randomUUID(),
    email,
    code,
    purpose: "login",
    expiresAt,
    used: "false",
  });

  return code;
}

export async function sendVerificationEmail(email: string, code: string, locale: LocaleCode = "en") {
  if (!resend) {
    console.warn("RESEND_API_KEY not configured, skipping email send");
    console.log(`Verification code for ${email}: ${code}`);
    return { success: true, id: "dev-mode" };
  }

  const { subject, html, text } = buildVerificationEmail(code, 10, locale);

  try {
    const result = await resend.emails.send({
      from: "Verification Code <send@dontreply.d1v.xyz>",
      to: [email],
      subject,
      html,
      text,
    });

    if (result.error) {
      throw new Error(result.error.message);
    }

    return result;
  } catch (error) {
    console.error("Failed to send verification email:", error);
    throw new Error("Failed to send verification email");
  }
}

export async function verifyCode(email: string, code: string) {
  // Find valid, unused code
  const results = await db
    .select()
    .from(verificationCodes)
    .where(
      and(
        eq(verificationCodes.email, email),
        eq(verificationCodes.code, code),
        eq(verificationCodes.purpose, "login"),
        eq(verificationCodes.used, "false"),
        gt(verificationCodes.expiresAt, new Date())
      )
    )
    .limit(1);

  if (results.length === 0) {
    return false;
  }

  const verification = results[0];

  // Mark code as used
  await db
    .update(verificationCodes)
    .set({ used: "true" })
    .where(eq(verificationCodes.id, verification.id));

  return true;
}

export async function findOrCreateUserByEmail(email: string) {
  // Active account can log in normally.
  const existingUsers = await db
    .select()
    .from(users)
    .where(and(eq(users.email, email), isNull(users.deletedAt)))
    .limit(1);

  if (existingUsers.length > 0) {
    return existingUsers[0];
  }

  // Create new user
  const username = email.split("@")[0];
  const newUser = {
    id: randomUUID(),
    username,
    displayName: username,
    email,
    avatarUrl: null as string | null,
    useTampon: null as boolean | null,
    deletedAt: null as Date | null,
    deletionReason: null as string | null,
    createdAt: new Date(),
    updatedAt: new Date(),
  };

  await db.insert(users).values(newUser);
  return newUser;
}
