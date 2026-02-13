import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'custom_payment_providers'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()

      table.string('name', 100).notNullable()
      table.string('code', 50).notNullable()
      table.string('phone_number', 50).notNullable()
      table.string('account_name', 200).nullable()
      table.text('instructions').nullable()
      table.string('logo_url', 500).nullable()
      table.specificType('countries', 'text[]').nullable()

      table.boolean('is_active').notNullable().defaultTo(true)
      table.integer('display_order').notNullable().defaultTo(0)

      table
        .integer('created_by')
        .unsigned()
        .nullable()
        .references('users.id')
        .onDelete('SET NULL')

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
