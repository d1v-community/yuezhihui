import Taro from '@tarojs/taro'
import { authMe } from '../services/auth'
import { onboardingV2State } from '../services/onboardingV2'
import { clearAuthToken, restoreAuthToken } from '../storage/authToken'

export async function ensureAuthedOrRedirect(): Promise<boolean> {
  const token = await restoreAuthToken()
  if (!token) {
    Taro.redirectTo({ url: '/pages/login/index' })
    return false
  }

  try {
    const me = await authMe()
    if (!('authenticated' in me) || me.authenticated !== true) {
      clearAuthToken()
      Taro.redirectTo({ url: '/pages/login/index' })
      return false
    }
    return true
  } catch {
    clearAuthToken()
    Taro.redirectTo({ url: '/pages/login/index' })
    return false
  }
}

// For pages that should only be reachable after onboarding is completed.
export async function ensureAuthedAndOnboardedOrRedirect(): Promise<boolean> {
  const ok = await ensureAuthedOrRedirect()
  if (!ok) return false

  try {
    const st = await onboardingV2State()
    if (st?.session?.status === 'completed') return true
    Taro.redirectTo({ url: '/pages/onboarding/index' })
    return false
  } catch {
    // If onboarding status can't be loaded, keep the user in-app but route to onboarding as safer default.
    Taro.redirectTo({ url: '/pages/onboarding/index' })
    return false
  }
}
