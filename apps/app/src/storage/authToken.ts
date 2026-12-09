import Taro from '@tarojs/taro'
import { STORAGE_KEYS } from './keys'
import { getStorageString, removeStorage, setStorageString } from './storage'

/**
 * Shared login state between the Remix website and this Taro H5 app.
 *
 * Both are served from the same origin (`/` and `/app/*`), but each stored the
 * JWT under its own key, so a website login looked "logged out" here. On H5 we
 * now mirror the token to the website's `auth-token` localStorage key and its
 * HttpOnly cookie, and adopt the website's token (or cookie) when ours is empty.
 */
const WEB_TOKEN_KEY = 'auth-token'

function isH5(): boolean {
  return Taro.getEnv() === Taro.ENV_TYPE.WEB && typeof window !== 'undefined'
}

function readWebToken(): string | null {
  try {
    const v = window.localStorage.getItem(WEB_TOKEN_KEY)
    return v && v.length > 0 ? v : null
  } catch {
    return null
  }
}

function writeWebToken(token: string | null) {
  try {
    if (token) window.localStorage.setItem(WEB_TOKEN_KEY, token)
    else window.localStorage.removeItem(WEB_TOKEN_KEY)
  } catch {
    // ignore
  }
}

/** Synchronous read: own key first, then the website's token on H5. */
export function getAuthToken(): string | null {
  const own = getStorageString(STORAGE_KEYS.authToken)
  if (own) return own
  if (!isH5()) return null
  const web = readWebToken()
  if (web) setStorageString(STORAGE_KEYS.authToken, web)
  return web
}

export function setAuthToken(token: string) {
  setStorageString(STORAGE_KEYS.authToken, token)
  if (!isH5()) return
  writeWebToken(token)
  // Let the website's SSR see the same session (sets the HttpOnly cookie).
  void fetch('/api/auth/sync-cookie', {
    method: 'POST',
    credentials: 'same-origin',
    headers: { Authorization: `Bearer ${token}` },
  }).catch(() => undefined)
}

/** Clear the local session. `serverLogout` also clears the website cookie (explicit sign-out). */
export function clearAuthToken(opts: { serverLogout?: boolean } = {}) {
  removeStorage(STORAGE_KEYS.authToken)
  if (!isH5()) return
  writeWebToken(null)
  if (opts.serverLogout) {
    void fetch('/api/auth/logout', { method: 'POST', credentials: 'same-origin' }).catch(() => undefined)
  }
}

/**
 * Async restore for app start: local keys, then the website's HttpOnly cookie
 * (exchanged for the token via `GET /api/auth/sync-cookie`).
 */
export async function restoreAuthToken(): Promise<string | null> {
  const token = getAuthToken()
  if (token || !isH5()) return token
  try {
    const res = await fetch('/api/auth/sync-cookie', { method: 'GET', credentials: 'same-origin' })
    if (!res.ok) return null
    const data = (await res.json()) as { token?: string }
    if (!data?.token) return null
    setStorageString(STORAGE_KEYS.authToken, data.token)
    writeWebToken(data.token)
    return data.token
  } catch {
    return null
  }
}
