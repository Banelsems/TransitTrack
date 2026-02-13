import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'package_subscriptions'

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

      table.enum('channel', ['EMAIL']).notNullable()
      table.string('destination', 254).notNullable()
      table.string('unsubscribe_token', 128).notNullable()
      table.integer('last_notified_event_id').unsigned().nullable()
      table.boolean('active').notNullable().defaultTo(true)

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.index(['tenant_id'])
      table.index(['package_id'])
      table.unique(['package_id', 'channel', 'destination'])
      table.unique(['unsubscribe_token'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
