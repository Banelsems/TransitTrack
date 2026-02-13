import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'shipping_rates'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()
      table
        .integer('tenant_id')
        .unsigned()
        .notNullable()
        .references('tenants.id')
        .onDelete('CASCADE')

      table.string('country_destination', 120).notNullable()
      table.enum('transport_type', ['AIR', 'SEA']).notNullable()
      table.decimal('price_per_kg', 12, 2).notNullable()
      table.decimal('minimum_charge', 12, 2).notNullable()
      table.integer('estimated_days').notNullable()
      table.boolean('active').notNullable().defaultTo(true)

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.index(['tenant_id'])
      table.index(['tenant_id', 'country_destination', 'transport_type'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
