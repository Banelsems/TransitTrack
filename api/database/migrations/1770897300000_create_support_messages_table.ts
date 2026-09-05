import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'support_messages'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()
      table
        .integer('ticket_id')
        .unsigned()
        .notNullable()
        .references('support_tickets.id')
        .onDelete('CASCADE')
      table.integer('author_user_id').unsigned().nullable().references('users.id').onDelete('SET NULL')
      table.enum('author_type', ['CUSTOMER', 'AGENT', 'SYSTEM']).notNullable().defaultTo('CUSTOMER')
      table.text('body').notNullable()
      table.timestamp('created_at').notNullable()

      table.index(['ticket_id'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
