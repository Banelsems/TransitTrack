function joinUrl(...parts) {
  const cleaned = parts
    .filter(Boolean)
    .map((p) => String(p))
    .map((p, idx) => {
      if (idx === 0) return p.replace(/\/+$/, '')
      return p.replace(/^\/+/, '').replace(/\/+$/, '')
    })
    .filter((p) => p.length > 0)

  if (cleaned.length === 0) return '/'
  const joined = cleaned.join('/')
  return joined.startsWith('/') ? joined : `/${joined}`
}

export function baseURL() {
  return process.env.NUXT_APP_BASE_URL ?? '/'
}

export function buildAssetsDir() {
  return process.env.NUXT_APP_BUILD_ASSETS_DIR ?? '/_nuxt/'
}

export function publicAssetsURL(...path) {
  const publicBase = process.env.NUXT_APP_CDN_URL ?? baseURL()
  return path.length ? joinUrl(publicBase, ...path) : publicBase
}

export function buildAssetsURL(...path) {
  return joinUrl(publicAssetsURL(), buildAssetsDir(), ...path)
}
