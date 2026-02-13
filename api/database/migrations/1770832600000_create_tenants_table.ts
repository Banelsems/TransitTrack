import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'tenants'

  async up() {
    this.schema.createTable(this.tableName, (table) => {
      table.increments('id').notNullable()

      table.string('name', 255).notNullable()
      table.string('slug', 100).notNullable().unique()

      table.string('brand_color', 7).nullable()
      table.string('logo_url', 2048).nullable()
      table.string('cover_image_url', 2048).nullable()
      table.text('description').nullable()

      table.string('whatsapp_number', 32).nullable()
      table.text('address_china').nullable()
      table.text('address_local').nullable()
      table.string('phone_china', 32).nullable()
      table.string('phone_local', 32).nullable()
      table.string('working_hours', 255).nullable()

      table.timestamp('created_at').notNullable()
      table.timestamp('updated_at').nullable()
    })
  }

  async down() {
    this.schema.dropTable(this.tableName)
  }
}
