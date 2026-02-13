import nodemailer from 'nodemailer'
import { DateTime } from 'luxon'
import type {
  NotificationProvider,
  NotificationSendResult,
} from '#services/tracking_event_notifications'
import { buildTrackingUpdateEmail } from '#services/notification_templates'

function isSmtpConfigured() {
  return Boolean(process.env.SMTP_HOST && process.env.SMTP_PORT && process.env.SMTP_FROM)
}

export function createSmtpNotificationProvider(): NotificationProvider {
  return {
    async sendTrackingUpdate({ channel, destination, event }): Promise<NotificationSendResult> {
      if (channel !== 'EMAIL') {
        return { status: 'SKIPPED', provider: 'smtp', reason: `Unsupported channel: ${channel}` }
      }

      if (!isSmtpConfigured()) {
        return { status: 'SKIPPED', provider: 'smtp', reason: 'SMTP not configured' }
      }

      const transporter = nodemailer.createTransport({
        host: process.env.SMTP_HOST,
        port: Number(process.env.SMTP_PORT),
        secure: process.env.SMTP_SECURE === 'true',
        auth:
          process.env.SMTP_USER && process.env.SMTP_PASS
            ? { user: process.env.SMTP_USER, pass: process.env.SMTP_PASS }
            : undefined,
      })

      const { subject, text } = buildTrackingUpdateEmail({
        event,
        landingUrl: process.env.LANDING_URL,
      })

      try {
        await transporter.sendMail({
          from: process.env.SMTP_FROM,
          to: destination,
          subject,
          text,
        })

        return { status: 'SENT', provider: 'smtp', sentAtIso: DateTime.utc().toISO()! }
      } catch (error: any) {
        return {
          status: 'FAILED',
          provider: 'smtp',
          error: error?.message ?? 'SMTP send failed',
        }
      }
    },
  }
}
