import env from '#start/env'
import db from '@adonisjs/lucid/services/db'
import type Tenant from '#models/tenant'

export default class TenantConnectionManager {
  static ensureConnection(tenant: Tenant): string {
    const connectionName = `tenant_${tenant.slug}`
    if (db.manager.has(connectionName)) {
      return connectionName
    }

    const databaseName = tenant.dbName ?? `transittrack_tenant_${tenant.slug}`

    db.manager.add(connectionName, {
      client: 'pg',
      connection: {
        host: tenant.dbHost ?? env.get('DB_HOST'),
        port: tenant.dbPort ?? env.get('DB_PORT'),
        user: tenant.dbUser ?? env.get('DB_USER'),
        password: env.get('DB_PASSWORD', ''),
        database: databaseName,
        ssl: (tenant.dbSsl ?? false) ? { rejectUnauthorized: false } : env.get('DB_SSL', 'false') === 'true' ? { rejectUnauthorized: false } : undefined,
      },
      migrations: {
        naturalSort: true,
        paths: ['database/migrations'],
      },
    })

    return connectionName
  }
}

