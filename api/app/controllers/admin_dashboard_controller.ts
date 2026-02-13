import type { HttpContext } from '@adonisjs/core/http'
import db from '@adonisjs/lucid/services/db'

export default class AdminDashboardController {
  async summary({ tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const connection = db.connection(tenantDb.connectionName)
    const tenantId = tenantDb.tenantId

    // Packages by status
    const byStatus = await connection
      .from('packages')
      .select('status')
      .count('* as count')
      .where('tenant_id', tenantId)
      .groupBy('status')

    // Financial totals
    const totals = await connection
      .from('packages')
      .where('tenant_id', tenantId)
      .select(connection.raw('coalesce(sum(coalesce(amount_due, 0)::numeric), 0) as total_amount_due'))
      .select(connection.raw('coalesce(sum(coalesce(amount_paid, 0)::numeric), 0) as total_amount_paid'))
      .select(connection.raw('coalesce(sum(weight_kg::numeric), 0) as total_weight_kg'))
      .first()

    // Recent packages (last 8)
    let recentPackages: any[] = []
    try {
      recentPackages = await connection
        .from('packages')
        .where('tenant_id', tenantId)
        .select('tracking_number', 'status', 'recipient_name', 'created_at')
        .orderBy('created_at', 'desc')
        .limit(8)
    } catch {
      // table may not have recipient_name column in all tenants
    }

    // Recent activity from tracking_events (last 10)
    let recentActivity: { description: string; time: string }[] = []
    try {
      const events = await connection
        .from('tracking_events')
        .join('packages', 'packages.id', 'tracking_events.package_id')
        .where('packages.tenant_id', tenantId)
        .select(
          'tracking_events.title',
          'tracking_events.description',
          'packages.tracking_number',
          'tracking_events.occurred_at'
        )
        .orderBy('tracking_events.occurred_at', 'desc')
        .limit(10)

      recentActivity = events.map((e: any) => ({
        description: `${e.tracking_number}: ${e.title || e.description || 'Mise à jour'}`,
        time: e.occurred_at
          ? new Date(e.occurred_at).toLocaleString('fr-FR', {
              day: 'numeric',
              month: 'short',
              hour: '2-digit',
              minute: '2-digit',
            })
          : '',
      }))
    } catch {
      // tracking_events table may not exist yet
    }

    // Monthly stats (last 6 months)
    let monthlyStats: { month: string; created: number; delivered: number }[] = []
    try {
      const monthNames = ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Jun', 'Jul', 'Aoû', 'Sep', 'Oct', 'Nov', 'Déc']
      const rows = await connection
        .from('packages')
        .where('tenant_id', tenantId)
        .select(
          connection.raw("to_char(created_at, 'YYYY-MM') as month_key"),
          connection.raw("extract(month from created_at)::int as month_num"),
          connection.raw("count(*) as total"),
          connection.raw("count(*) filter (where status = 'DELIVERED') as delivered")
        )
        .where('created_at', '>=', connection.raw("now() - interval '6 months'"))
        .groupByRaw("to_char(created_at, 'YYYY-MM'), extract(month from created_at)")
        .orderBy('month_key', 'asc')

      monthlyStats = rows.map((r: any) => ({
        month: monthNames[(r.month_num - 1) % 12] || r.month_key,
        created: Number(r.total),
        delivered: Number(r.delivered),
      }))
    } catch {
      // fallback if query fails
    }

    // Transport distribution (based on shipment type or package metadata)
    let transportDistribution = { sea: 55, air: 30, road: 15 }
    try {
      const dist = await connection
        .from('shipments')
        .where('tenant_id', tenantId)
        .select('type')
        .count('* as count')
        .groupBy('type')

      if (dist.length > 0) {
        const map: Record<string, number> = {}
        for (const row of dist) {
          map[(row as any).type?.toLowerCase()] = Number((row as any).count)
        }
        transportDistribution = {
          sea: map['sea'] ?? map['maritime'] ?? 0,
          air: map['air'] ?? 0,
          road: map['road'] ?? map['land'] ?? 0,
        }
      }
    } catch {
      // shipments table may not exist
    }

    return {
      packages_by_status: Object.fromEntries(byStatus.map((r: any) => [r.status, Number(r.count)])),
      totals: {
        total_weight_kg: Number((totals as any)?.total_weight_kg ?? 0),
        total_amount_due: Number((totals as any)?.total_amount_due ?? 0),
        total_amount_paid: Number((totals as any)?.total_amount_paid ?? 0),
      },
      recent_packages: recentPackages,
      recent_activity: recentActivity,
      monthly_stats: monthlyStats,
      transport_distribution: transportDistribution,
    }
  }
}
