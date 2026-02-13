import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'users'

  async up() {
    this.schema.alterTable(this.tableName, (table) => {
      table
        .integer('tenant_id')
        .unsigned()
        .nullable()
        .references('tenants.id')
        .onDelete('CASCADE')

      table.enum('role', ['ADMIN', 'STAFF']).notNullable().defaultTo('STAFF')
      table.boolean('is_active').notNullable().defaultTo(true)
    })

    this.schema.alterTable(this.tableName, (table) => {
      table.dropUnique(['email'])
      table.unique(['tenant_id', 'email'])
      table.index(['tenant_id'])
    })
  }

  async down() {
    this.schema.alterTable(this.tableName, (table) => {
      table.dropIndex(['tenant_id'])
      table.dropUnique(['tenant_id', 'email'])
      table.unique(['email'])

      table.dropColumn('is_active')
      table.dropColumn('role')
      table.dropColumn('tenant_id')
    })
  }
}
