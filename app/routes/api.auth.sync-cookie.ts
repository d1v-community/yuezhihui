import type { ActionFunctionArgs, LoaderFunctionArgs } from "@remix-run/node";
import { getTokenFromRequest } from "~/services/jwt.server";
import { createAuthHeaders, getUserFromRequest } from "~/utils/auth.server";

/**
 * GET: exchange a valid website session cookie for its token, so the `/app`
 * H5 client (same origin, Bearer-based) can pick up a login made on the website.
 */
export async function loader({ request }: LoaderFunctionArgs) {
  const token = getTokenFromRequest(request);
  const user = token ? await getUserFromRequest(request) : null;
  if (!token || !user) {
    return Response.json({ success: false, error: "Unauthorized" }, { status: 401, headers: { "Cache-Control": "no-store" } });
  }
  return Response.json({ success: true, token }, { status: 200, headers: { "Cache-Control": "no-store" } });
}

/** POST: set the HttpOnly session cookie from a Bearer token (login made in `/app`). */
export async function action({ request }: ActionFunctionArgs) {
  const token = getTokenFromRequest(request);
  if (!token) {
    return Response.json({ success: false, error: "Unauthorized" }, { status: 401 });
  }

  const headers = createAuthHeaders(token);
  return Response.json({ success: true }, { status: 200, headers });
}
