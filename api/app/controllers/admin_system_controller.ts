import type { HttpContext } from '@adonisjs/core/http'
import db from '@adonisjs/lucid/services/db'

export default class AdminSystemController {
  async health({ response }: HttpContext) {
    const checks: Record<string, any> = {
      status: 'ok',
      timestamp: new Date().toISOString(),
      services: {},
    }

    // Check PostgreSQL
    try {
      const start = Date.now()
      await db.rawQuery('SELECT 1')
      checks.services.postgres = {
        status: 'up',
        latency_ms: Date.now() - start,
      }
    } catch (err: any) {
      checks.services.postgres = { status: 'down', error: err.message }
      checks.status = 'degraded'
    }

    // Check Redis (if available)
    try {
      const start = Date.now()
      // @ts-ignore - Redis may not be installed
      const redis = await import('@adonisjs/redis/services/main')
      await redis.default.ping()
      checks.services.redis = {
        status: 'up',
        latency_ms: Date.now() - start,
      }
    } catch {
      checks.services.redis = { status: 'unavailable' }
    }

    // Memory usage
    const mem = process.memoryUsage()
    checks.system = {
      uptime_seconds: Math.floor(process.uptime()),
      memory: {
        rss_mb: Math.round(mem.rss / 1024 / 1024),
        heap_used_mb: Math.round(mem.heapUsed / 1024 / 1024),
        heap_total_mb: Math.round(mem.heapTotal / 1024 / 1024),
      },
      node_version: process.version,
    }

    return response.ok(checks)
  }

  async auditLogs({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const page = request.input('page', 1)
    const limit = request.input('limit', 50)
    const action = request.input('action', '')
    const entity = request.input('entity', '')

    try {
      let query = db.connection(tenantDb.connectionName)
        .from('tenant_audit_logs')
        .orderBy('created_at', 'desc')

      if (action) {
        query = query.where('action', action)
      }
      if (entity) {
        query = query.where('entity', entity)
      }

      const logs = await query.paginate(page, limit)
      return response.ok(logs)
    } catch {
      return response.ok({ data: [], meta: { total: 0, per_page: limit, current_page: page } })
    }
  }

  async commandCenterSummary({ tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const conn = tenantDb.connectionName
    const tid = tenantDb.tenantId

    try {
      const [shipmentStats] = await db.connection(conn)
        .from('shipments')
        .where('tenant_id', tid)
        .select(
          db.raw("COUNT(*) as total"),
          db.raw("COUNT(*) FILTER (WHERE status = 'IN_TRANSIT') as in_transit"),
          db.raw("COUNT(*) FILTER (WHERE status = 'ARRIVED') as arrived"),
          db.raw("COUNT(*) FILTER (WHERE status = 'DELIVERED') as delivered"),
          db.raw("COUNT(*) FILTER (WHERE status = 'CANCELLED') as cancelled"),
        )

      const [packageStats] = await db.connection(conn)
        .from('packages')
        .where('tenant_id', tid)
        .select(
          db.raw("COUNT(*) as total"),
          db.raw("COUNT(*) FILTER (WHERE status = 'IN_TRANSIT') as in_transit"),
          db.raw("COUNT(*) FILTER (WHERE status = 'DELIVERED') as delivered"),
          db.raw("COALESCE(SUM(CAST(amount_due AS NUMERIC)), 0) as total_revenue"),
        )

      const transportDistribution = await db.connection(conn)
        .from('shipments')
        .where('tenant_id', tid)
        .select('transport_type')
        .count('* as count')
        .groupBy('transport_type')

      const recentEvents = await db.connection(conn)
        .from('tracking_events')
        .join('packages', 'packages.id', 'tracking_events.package_id')
        .where('packages.tenant_id', tid)
        .select('tracking_events.*', 'packages.tracking_number')
        .orderBy('tracking_events.created_at', 'desc')
        .limit(10)

      return response.ok({
        shipments: shipmentStats,
        packages: packageStats,
        transport_distribution: transportDistribution,
        recent_events: recentEvents,
      })
    } catch (err: any) {
      return response.ok({
        shipments: { total: 0, in_transit: 0, arrived: 0, delivered: 0, cancelled: 0 },
        packages: { total: 0, in_transit: 0, delivered: 0, total_revenue: 0 },
        transport_distribution: [],
        recent_events: [],
        _error: err.message,
      })
    }
  }
}
