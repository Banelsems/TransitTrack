import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'payment_proof_files'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()

      table
        .integer('payment_id')
        .unsigned()
        .notNullable()
        .references('payments.id')
        .onDelete('CASCADE')

      table.string('file_url', 500).notNullable()
      table.string('file_name', 255).nullable()
      table.string('file_type', 50).nullable()
      table.integer('file_size').nullable()

      table.timestamp('uploaded_at').notNullable()
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
