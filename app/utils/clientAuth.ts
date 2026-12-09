/** localStorage key the website keeps the JWT under. */
export const WEB_TOKEN_KEY = "auth-token";
/** Key the Taro H5 app (`/app`, same origin) keeps the JWT under. */
const APP_TOKEN_KEY = "auth.token";

/** Forget the session on this device for both the website and the `/app` H5 app. */
export function clearClientAuth() {
  try {
    localStorage.removeItem(WEB_TOKEN_KEY);
    localStorage.removeItem(APP_TOKEN_KEY);
  } catch {
    // noop
  }
}
