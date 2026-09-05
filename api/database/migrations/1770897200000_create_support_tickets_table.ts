import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'support_tickets'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()
      table
        .integer('tenant_id')
        .unsigned()
        .notNullable()
        .references('tenants.id')
        .onDelete('CASCADE')
      table.integer('requester_user_id').unsigned().nullable().references('users.id').onDelete('SET NULL')
      table.string('requester_email', 255).nullable()
      table.string('subject', 500).notNullable()
      table
        .enum('status', ['OPEN', 'IN_PROGRESS', 'WAITING', 'RESOLVED', 'CLOSED'])
        .notNullable()
        .defaultTo('OPEN')
      table
        .enum('priority', ['LOW', 'MEDIUM', 'HIGH', 'URGENT'])
        .notNullable()
        .defaultTo('MEDIUM')
      table.integer('assigned_to').unsigned().nullable().references('users.id').onDelete('SET NULL')
      table.timestamp('sla_due_at').nullable()
      table.timestamp('resolved_at').nullable()
      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.index(['tenant_id'])
      table.index(['status'])
      table.index(['priority'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
