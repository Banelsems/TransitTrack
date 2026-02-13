import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'tracking_events'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()

      table
        .integer('tenant_id')
        .unsigned()
        .notNullable()
        .references('tenants.id')
        .onDelete('CASCADE')

      table
        .integer('package_id')
        .unsigned()
        .notNullable()
        .references('packages.id')
        .onDelete('CASCADE')

      table
        .enum('status', ['CREATED', 'IN_TRANSIT', 'ARRIVED', 'DELIVERED', 'CANCELLED'])
        .notNullable()
      table.string('title', 160).nullable()
      table.text('description').nullable()
      table.string('location', 160).nullable()
      table.timestamp('occurred_at').notNullable()

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.index(['tenant_id'])
      table.index(['package_id'])
      table.index(['package_id', 'occurred_at'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
