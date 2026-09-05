import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  protected tableName = 'shipments'

  async up() {
    this.schema.alterTable(this.tableName, (table) => {
      table.enum('transport_type', ['AIR', 'SEA', 'ROAD']).notNullable().defaultTo('SEA')
      table.string('origin', 255).nullable()
      table.string('destination', 255).nullable()
      table.string('carrier', 255).nullable()
      table.timestamp('departed_at').nullable()
      table.timestamp('arrived_at').nullable()
      table.timestamp('estimated_arrival').nullable()
    })
  }

  async down() {
    this.schema.alterTable(this.tableName, (table) => {
      table.dropColumn('transport_type')
      table.dropColumn('origin')
      table.dropColumn('destination')
      table.dropColumn('carrier')
      table.dropColumn('departed_at')
      table.dropColumn('arrived_at')
      table.dropColumn('estimated_arrival')
    })
  }
}
