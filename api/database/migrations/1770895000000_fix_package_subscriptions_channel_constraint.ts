import { BaseSchema } from '@adonisjs/lucid/schema'

export default class extends BaseSchema {
  static disableTransactions = true

  async up() {
    if (this.db.dialect.name !== 'postgres') {
      return
    }

    await this.schema.raw(`
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_type WHERE typname = 'package_subscriptions_channel_enum') THEN
    EXECUTE 'ALTER TYPE package_subscriptions_channel_enum ADD VALUE IF NOT EXISTS ''PUSH''';
  END IF;

  IF EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'package_subscriptions_channel_check') THEN
    EXECUTE 'ALTER TABLE package_subscriptions DROP CONSTRAINT package_subscriptions_channel_check';
  END IF;

  EXECUTE 'ALTER TABLE package_subscriptions ADD CONSTRAINT package_subscriptions_channel_check CHECK (channel IN (''EMAIL'', ''PUSH''))';
END
$$;
`)
  }

  async down() {}
}

