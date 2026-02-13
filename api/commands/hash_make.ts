import { BaseCommand, flags } from '@adonisjs/core/ace'
import hash from '@adonisjs/core/services/hash'

export default class HashMake extends BaseCommand {
  static commandName = 'hash:make'
  static description = 'Create a hash from a plain text value'
  static options = { startApp: true }

  @flags.string({ description: 'Plain text' })
  declare plain: string

  async run() {
    const hashed = await hash.make(this.plain)
    this.logger.info(hashed)
  }
}

