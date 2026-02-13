import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'tenants'

  async up() {
    this.schema.alterTable(this.tableName, (table) => {
      table.boolean('is_demo').notNullable().defaultTo(false)
      table.timestamp('demo_expires_at').nullable()
      table
        .integer('plan_id')
        .unsigned()
        .nullable()
        .references('plans.id')
        .onDelete('SET NULL')
    })
  }

  async down() {
    this.schema.alterTable(this.tableName, (table) => {
      table.dropColumn('is_demo')
      table.dropColumn('demo_expires_at')
      table.dropColumn('plan_id')
    })
  }
}
