import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'payments'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()

      table
        .integer('user_id')
        .unsigned()
        .nullable()
        .references('users.id')
        .onDelete('SET NULL')

      table
        .integer('plan_id')
        .unsigned()
        .notNullable()
        .references('plans.id')
        .onDelete('RESTRICT')

      table
        .integer('tenant_id')
        .unsigned()
        .nullable()
        .references('tenants.id')
        .onDelete('SET NULL')

      table
        .integer('payment_method_id')
        .unsigned()
        .nullable()
        .references('payment_methods.id')
        .onDelete('SET NULL')

      table
        .integer('custom_provider_id')
        .unsigned()
        .nullable()
        .references('custom_payment_providers.id')
        .onDelete('SET NULL')

      // Amounts
      table.decimal('amount', 10, 2).notNullable()
      table.string('currency', 10).notNullable().defaultTo('EUR')
      table.string('billing_cycle', 20).notNullable().defaultTo('monthly')

      // Status
      table
        .string('status', 50)
        .notNullable()
        .defaultTo('pending')

      // Transaction details
      table.string('transaction_id', 200).nullable()
      table.jsonb('transaction_data').nullable()

      // Proof (manual payments)
      table.string('proof_file_url', 500).nullable()
      table.timestamp('proof_submitted_at').nullable()
      table.jsonb('proof_data').nullable()

      // Validation
      table
        .integer('validated_by')
        .unsigned()
        .nullable()
        .references('users.id')
        .onDelete('SET NULL')
      table.timestamp('validated_at').nullable()
      table.text('validation_notes').nullable()
      table.text('rejection_reason').nullable()

      // User info snapshot (in case user not logged in)
      table.string('user_email', 255).nullable()
      table.string('user_name', 200).nullable()
      table.string('company_name', 200).nullable()

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()
      table.timestamp('completed_at').nullable()

      table.index(['user_id'])
      table.index(['status'])
      table.index(['tenant_id'])
      table.index(['plan_id'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
