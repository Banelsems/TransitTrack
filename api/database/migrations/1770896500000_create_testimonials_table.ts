import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'testimonials'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()

      table
        .integer('tenant_id')
        .unsigned()
        .nullable()
        .references('tenants.id')
        .onDelete('SET NULL')

      table
        .integer('user_id')
        .unsigned()
        .nullable()
        .references('users.id')
        .onDelete('SET NULL')

      // Author info
      table.string('author_name', 200).notNullable()
      table.string('author_email', 255).nullable()
      table.string('author_company', 200).nullable()
      table.string('author_role', 100).nullable()
      table.string('author_avatar_url', 500).nullable()

      // Content
      table.text('content').notNullable()
      table.integer('rating').notNullable().defaultTo(5)

      // Status
      table.string('status', 50).notNullable().defaultTo('pending')
      table.string('language', 10).notNullable().defaultTo('fr')

      // Moderation
      table
        .integer('moderated_by')
        .unsigned()
        .nullable()
        .references('users.id')
        .onDelete('SET NULL')
      table.timestamp('moderated_at').nullable()
      table.text('rejection_reason').nullable()

      // Display
      table.boolean('is_featured').notNullable().defaultTo(false)
      table.integer('display_order').notNullable().defaultTo(0)

      // Source
      table.string('source', 50).notNullable().defaultTo('platform')

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()

      table.index(['status'])
      table.index(['tenant_id'])
      table.index(['is_featured'])
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
