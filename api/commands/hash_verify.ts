import { BaseCommand, flags } from '@adonisjs/core/ace'
import hash from '@adonisjs/core/services/hash'

export default class HashVerify extends BaseCommand {
  static commandName = 'hash:verify'
  static description = 'Verify a hash against a plain text value'
  static options = { startApp: true }

  @flags.string({ description: 'Hashed value' })
  declare hashed: string

  @flags.string({ description: 'Plain text' })
  declare plain: string

  async run() {
    const hashed = this.hashed.trim()
    const plain = this.plain
    const ok = await hash.verify(hashed, plain)
    this.logger.info(String(ok))
  }
}
