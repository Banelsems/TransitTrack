import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'packages'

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
        .integer('shipment_id')
        .unsigned()
        .nullable()
        .references('shipments.id')
        .onDelete('SET NULL')

      table.string('tracking_number', 80).notNullable()
      table
        .enum('status', ['CREATED', 'IN_TRANSIT', 'ARRIVED', 'DELIVERED', 'CANCELLED'])
        .notNullable()
        .defaultTo('CREATED')

      table.decimal('weight_kg', 12, 3).nullable()
      table.text('description').nullable()

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.index(['tenant_id'])
      table.index(['shipment_id'])
      table.index(['tracking_number'])
      table.unique(['tenant_id', 'tracking_number'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
