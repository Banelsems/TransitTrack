import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'users'

  async up() {
    this.schema.alterTable(this.tableName, (table) => {
      table.timestamp('last_login_at').nullable()
      table.timestamp('invited_at').nullable()
      table.integer('invited_by').unsigned().nullable().references('users.id').onDelete('SET NULL')
    })
  }

  async down() {
    this.schema.alterTable(this.tableName, (table) => {
      table.dropColumn('last_login_at')
      table.dropColumn('invited_at')
      table.dropColumn('invited_by')
    })
  }
}
