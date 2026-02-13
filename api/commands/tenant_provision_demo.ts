import { BaseCommand, flags } from '@adonisjs/core/ace'
import Tenant from '#models/tenant'
import Package from '#models/package'
import PackageRoute from '#models/package_route'
import env from '#start/env'

export default class TenantProvisionDemo extends BaseCommand {
  static commandName = 'tenant:provision:demo'
  static description = 'Provision demo tenants (demo, cargo, air) and populate package_routes'
  static options = {
    startApp: true,
  }

  @flags.boolean({ description: 'Run migrations on tenant databases' })
  declare migrate?: boolean

  @flags.boolean({ description: 'Seed tenant databases' })
  declare seed?: boolean

  async run() {
    const slugs = ['demo', 'cargo', 'air']

    for (const slug of slugs) {
      const dbName = `transittrack_tenant_${slug}`
      await this.kernel.exec('tenant:provision', [
        slug,
        '--db-name',
        dbName,
        this.migrate ? '--migrate' : undefined,
        this.seed ? '--seed' : undefined,
      ].filter(Boolean) as string[])

      await Tenant.updateOrCreate({ slug }, { dbName })
    }

    const db = await this.app.container.make('lucid.db')
    for (const slug of slugs) {
      const tenant = await Tenant.query().where('slug', slug).firstOrFail()
      const connectionName = `tenant_${slug}`
      if (!db.manager.has(connectionName)) {
        db.manager.add(connectionName, {
          client: 'pg',
          connection: {
            host: env.get('DB_HOST'),
            port: env.get('DB_PORT'),
            user: env.get('DB_USER'),
            password: env.get('DB_PASSWORD', ''),
            database: tenant.dbName ?? `transittrack_tenant_${slug}`,
            ssl: env.get('DB_SSL', 'false') === 'true' ? { rejectUnauthorized: false } : undefined,
          },
          migrations: {
            naturalSort: true,
            paths: ['database/migrations'],
          },
        })
      }

      const tenantPackages = await Package.query({ connection: connectionName }).select(['trackingNumber'])
      for (const pkg of tenantPackages) {
        await PackageRoute.updateOrCreate(
          { trackingNumber: pkg.trackingNumber },
          { tenantId: tenant.id }
        )
      }
    }
  }
}
