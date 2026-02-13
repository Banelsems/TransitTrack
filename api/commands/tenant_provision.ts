import { BaseCommand, args, flags } from '@adonisjs/core/ace'
import env from '#start/env'
import { Client } from 'pg'

type TenantDbConfig = {
  host: string
  port: number
  user: string
  password: string
  database: string
  ssl: boolean
}

export default class TenantProvision extends BaseCommand {
  static commandName = 'tenant:provision'
  static description = 'Provision a tenant database (create DB, run migrations, seed data)'
  static options = {
    startApp: true,
  }

  @args.string({ description: 'Tenant slug' })
  declare slug: string

  @flags.string({ description: 'Tenant database name (defaults to transittrack_tenant_<slug>)' })
  declare dbName?: string

  @flags.boolean({ description: 'Run migrations for tenant DB' })
  declare migrate?: boolean

  @flags.boolean({ description: 'Seed tenant DB (requires --migrate or existing schema)' })
  declare seed?: boolean

  @flags.boolean({ description: 'Skip creating the database' })
  declare skipCreateDb?: boolean

  private getTenantDbConfig(): TenantDbConfig {
    const defaultDbName = `transittrack_tenant_${this.slug}`
    return {
      host: env.get('DB_HOST'),
      port: env.get('DB_PORT'),
      user: env.get('DB_USER'),
      password: env.get('DB_PASSWORD', ''),
      database: this.dbName ?? defaultDbName,
      ssl: env.get('DB_SSL', 'false') === 'true',
    }
  }

  private async ensureDatabaseExists(config: TenantDbConfig) {
    const adminDb = env.get('DB_ADMIN_DATABASE', 'postgres')
    const client = new Client({
      host: config.host,
      port: config.port,
      user: config.user,
      password: config.password || undefined,
      database: adminDb,
      ssl: config.ssl ? { rejectUnauthorized: false } : undefined,
    })

    await client.connect()
    const exists = await client.query('select 1 from pg_database where datname = $1', [config.database])
    if (exists.rowCount === 0) {
      await client.query(`create database "${config.database}"`)
    }
    await client.end()
  }

  private async registerTenantConnection(connectionName: string, config: TenantDbConfig) {
    const db = await this.app.container.make('lucid.db')

    if (db.manager.has(connectionName)) {
      return
    }

    db.manager.add(connectionName, {
      client: 'pg',
      connection: {
        host: config.host,
        port: config.port,
        user: config.user,
        password: config.password,
        database: config.database,
        ssl: config.ssl ? { rejectUnauthorized: false } : undefined,
      },
      migrations: {
        naturalSort: true,
        paths: ['database/migrations'],
      },
    })
  }

  async run() {
    const config = this.getTenantDbConfig()
    const connectionName = `tenant_${this.slug}`

    if (!this.skipCreateDb) {
      await this.ensureDatabaseExists(config)
    }

    await this.registerTenantConnection(connectionName, config)

    if (this.migrate) {
      const result = await this.kernel.exec('migration:run', ['-c', connectionName])
      if (result.exitCode !== 0) {
        this.exitCode = result.exitCode
        return
      }
    }

    if (this.seed) {
      process.env.TENANT_SLUG = this.slug
      process.env.TENANT_DB_NAME = config.database
      const result = await this.kernel.exec('db:seed', [
        '-c',
        connectionName,
        '--compact-output',
        '-f',
        'database/seeders/tenant_db_seeder',
      ])
      if (result.exitCode !== 0) {
        this.exitCode = result.exitCode
      }
    }
  }
}
