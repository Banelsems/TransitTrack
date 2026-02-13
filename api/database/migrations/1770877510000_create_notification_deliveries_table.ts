import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'notification_deliveries'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()

      table
        .integer('subscription_id')
        .unsigned()
        .notNullable()
        .references('package_subscriptions.id')
        .onDelete('CASCADE')

      table
        .integer('tracking_event_id')
        .unsigned()
        .notNullable()
        .references('tracking_events.id')
        .onDelete('CASCADE')

      table.string('provider', 40).notNullable()
      table.enum('status', ['SENT', 'FAILED', 'SKIPPED']).notNullable()
      table.text('error').nullable()
      table.timestamp('sent_at').nullable()

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.index(['subscription_id'])
      table.index(['tracking_event_id'])
      table.unique(['subscription_id', 'tracking_event_id'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
