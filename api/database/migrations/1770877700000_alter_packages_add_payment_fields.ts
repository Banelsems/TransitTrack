import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'packages'

  async up() {
    this.schema.alterTable(this.tableName, (table) => {
      table
        .string('payment_status', 20)
        .notNullable()
        .defaultTo('UNPAID')

      table.decimal('amount_due', 12, 2).nullable()
      table.decimal('amount_paid', 12, 2).nullable()
      table.timestamp('paid_at').nullable()
      table.string('payment_method', 40).nullable()
      table.text('receipt_ref').nullable()

      table.index(['payment_status'])
    })
  }

  async down() {
    this.schema.alterTable(this.tableName, (table) => {
      table.dropIndex(['payment_status'])
      table.dropColumns('payment_status', 'amount_due', 'amount_paid', 'paid_at', 'payment_method', 'receipt_ref')
    })
  }
}
