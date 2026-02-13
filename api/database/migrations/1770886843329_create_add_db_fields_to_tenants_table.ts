import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'tenants'

  async up() {
    this.schema.alterTable(this.tableName, (table) => {
      table.string('custom_domain').nullable().unique()
      table.string('db_name').nullable()
      table.string('db_host').nullable()
      table.integer('db_port').nullable()
      table.string('db_user').nullable()
      table.text('db_password_encrypted').nullable()
      table.boolean('db_ssl').notNullable().defaultTo(false)
    })
  }

  async down() {
    this.schema.alterTable(this.tableName, (table) => {
      table.dropColumn('custom_domain')
      table.dropColumn('db_name')
      table.dropColumn('db_host')
      table.dropColumn('db_port')
      table.dropColumn('db_user')
      table.dropColumn('db_password_encrypted')
      table.dropColumn('db_ssl')
    })
  }
}
