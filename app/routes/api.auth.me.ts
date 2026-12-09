import type { LoaderFunctionArgs } from "@remix-run/node";
import { getTokenFromRequest } from "~/services/jwt.server";
import { createAuthHeaders, getUserFromRequest } from "~/utils/auth.server";

export async function loader({ request }: LoaderFunctionArgs) {
  const user = await getUserFromRequest(request);

  if (!user) {
    return Response.json({ authenticated: false }, { status: 200 });
  }

  // Sliding refresh: keep the session cookie alive while the user keeps visiting.
  const token = getTokenFromRequest(request);
  return Response.json(
    {
      authenticated: true,
      user: {
        id: user.id,
        username: user.username,
        email: user.email,
        displayName: user.displayName,
        avatarUrl: user.avatarUrl,
        useTampon: user.useTampon ?? null,
        role: user.role,
      },
    },
    token ? { headers: createAuthHeaders(token) } : undefined,
  );
}
