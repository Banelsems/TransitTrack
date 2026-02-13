import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'plans'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()

      table.string('name', 100).notNullable()
      table.string('code', 50).notNullable().unique()
      table.text('description').nullable()

      table.decimal('price_monthly', 10, 2).notNullable().defaultTo(0)
      table.decimal('price_yearly', 10, 2).nullable()
      table.string('currency', 10).notNullable().defaultTo('EUR')

      table.integer('max_packages_per_month').nullable()
      table.integer('max_users').nullable()
      table.boolean('custom_branding').notNullable().defaultTo(false)
      table.boolean('whatsapp_notifications').notNullable().defaultTo(false)
      table.boolean('online_payments').notNullable().defaultTo(false)
      table.boolean('custom_domain').notNullable().defaultTo(false)
      table.boolean('api_access').notNullable().defaultTo(false)
      table.boolean('priority_support').notNullable().defaultTo(false)

      table.jsonb('features').nullable()

      table.boolean('is_active').notNullable().defaultTo(true)
      table.boolean('is_popular').notNullable().defaultTo(false)
      table.integer('display_order').notNullable().defaultTo(0)

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
