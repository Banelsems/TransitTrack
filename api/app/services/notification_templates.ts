import type { TrackingEventForNotification } from '#services/tracking_event_notifications'

export function buildTrackingUpdateEmail(params: { event: TrackingEventForNotification; landingUrl?: string }) {
  const { event } = params
  const subject = `[${event.tenantName}] Mise à jour colis ${event.trackingNumber}: ${event.status}`
  const trackUrl = params.landingUrl
    ? `${params.landingUrl.replace(/\/$/, '')}/track?q=${encodeURIComponent(event.trackingNumber)}`
    : null

  const lines: string[] = []
  lines.push(`Bonjour,`)
  lines.push('')
  lines.push(`Votre colis ${event.trackingNumber} a été mis à jour.`)
  lines.push(`Statut: ${event.status}`)
  if (event.title) lines.push(`Titre: ${event.title}`)
  if (event.location) lines.push(`Lieu: ${event.location}`)
  lines.push(`Date: ${event.occurredAtIso}`)
  if (event.description) {
    lines.push('')
    lines.push(event.description)
  }
  if (trackUrl) {
    lines.push('')
    lines.push(`Suivre: ${trackUrl}`)
  }
  lines.push('')
  lines.push(`— ${event.tenantName}`)

  return { subject, text: lines.join('\n') }
}
