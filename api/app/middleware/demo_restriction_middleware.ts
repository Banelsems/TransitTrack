import type { HttpContext } from '@adonisjs/core/http'
import type { NextFn } from '@adonisjs/core/types/http'

export default class DemoRestrictionMiddleware {
  async handle(ctx: HttpContext, next: NextFn) {
    const tenant = ctx.tenant

    if (tenant?.isDemo) {
      const method = ctx.request.method()

      // Allow GET requests (read-only)
      if (method === 'GET') {
        return next()
      }

      // Block write operations on demo tenants
      const allowedPaths = [
        '/api/admin/auth/login',
        '/api/demo/',
      ]

      const url = ctx.request.url()
      const isAllowed = allowedPaths.some((path) => url.startsWith(path))

      if (!isAllowed) {
        return ctx.response.status(403).json({
          error: "Cette action n'est pas disponible en mode démo",
          message: 'Créez un compte réel pour accéder à cette fonctionnalité',
          cta: '/platform/pricing',
        })
      }
    }

    return next()
  }
}
