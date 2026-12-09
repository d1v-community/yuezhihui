import { db } from "~/db/db.server";
import { users } from "~/db/schema";
import { verifyToken, getTokenFromRequest } from "~/services/jwt.server";
import { and, eq, isNull } from "drizzle-orm";
import type { User } from "~/db/schema";

export async function getUserFromRequest(request: Request): Promise<User | null> {
  const token = getTokenFromRequest(request);

  if (!token) {
    return null;
  }

  const payload = verifyToken(token);
  if (!payload) {
    return null;
  }

  try {
    const userResults = await db
      .select()
      .from(users)
      .where(and(eq(users.id, payload.userId), isNull(users.deletedAt)))
      .limit(1);

    if (userResults.length === 0) {
      return null;
    }

    return userResults[0];
  } catch (error) {
    // If the database is not configured (for example, missing DATABASE_URL),
    // we treat this as "no user" instead of crashing the request.
    console.error("Failed to load user from database:", error);
    return null;
  }
}

export async function requireUser(request: Request): Promise<User> {
  const user = await getUserFromRequest(request);

  if (!user) {
    throw new Response("Unauthorized", { status: 401 });
  }

  return user;
}

export function isAdmin(user: Pick<User, "role"> | null | undefined): boolean {
  return user?.role === "admin";
}

/** Throws 401 when signed out and 403 when the user is not an admin. */
export async function requireAdmin(request: Request): Promise<User> {
  const user = await requireUser(request);
  if (!isAdmin(user)) {
    throw new Response("Forbidden", { status: 403 });
  }
  return user;
}

// Browsers cap cookie lifetime at ~400 days; /api/auth/me refreshes it on each visit.
const SESSION_COOKIE_MAX_AGE = 400 * 24 * 60 * 60;

export function createAuthHeaders(token: string): HeadersInit {
  return {
    "Set-Cookie": `auth-token=${token}; HttpOnly; Path=/; SameSite=None; Max-Age=${SESSION_COOKIE_MAX_AGE}; ${process.env.NODE_ENV === "production" ? "Secure;" : ""}`,
  };
}

export function createLogoutHeaders(): HeadersInit {
  return {
    "Set-Cookie": `auth-token=; HttpOnly; Path=/; SameSite=None; Max-Age=0; ${process.env.NODE_ENV === "production" ? "Secure;" : ""}`,
  };
}
