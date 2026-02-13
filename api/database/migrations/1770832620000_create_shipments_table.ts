import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'shipments'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()
      table
        .integer('tenant_id')
        .unsigned()
        .notNullable()
        .references('tenants.id')
        .onDelete('CASCADE')

      table.string('reference', 80).nullable()
      table
        .enum('status', ['CREATED', 'IN_TRANSIT', 'ARRIVED', 'DELIVERED', 'CANCELLED'])
        .notNullable()
        .defaultTo('CREATED')
      table.text('notes').nullable()

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.index(['tenant_id'])
      table.unique(['tenant_id', 'reference'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
