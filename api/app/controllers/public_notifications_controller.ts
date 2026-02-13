import type { HttpContext } from '@adonisjs/core/http'
import crypto from 'node:crypto'
import Package from '#models/package'
import PackageSubscription from '#models/package_subscription'
import TrackingRouterService from '#services/tracking_router_service'

function isValidEmail(email: string) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)
}

export default class PublicNotificationsController {
  async subscribe({ params, request, response }: HttpContext) {
    const trackingNumber = params.trackingNumber
    const email = String(request.input('email') ?? '').trim().toLowerCase()
    const pushToken = String(request.input('push_token') ?? '').trim()

    if (!email && !pushToken) {
      return response.badRequest({ message: 'Email ou token requis' })
    }

    if (email && !isValidEmail(email)) {
      return response.badRequest({ message: 'Email invalide' })
    }

    if (pushToken && (pushToken.length < 10 || pushToken.length > 512)) {
      return response.badRequest({ message: 'Token invalide' })
    }

    const channel = pushToken ? 'PUSH' : 'EMAIL'
    const destination = pushToken ? pushToken : email

    const routed = await TrackingRouterService.resolveTenantForTrackingNumber(trackingNumber)
    if (routed) {
      const pkg = await Package.query({ connection: routed.connectionName })
        .where('tracking_number', trackingNumber)
        .first()

      if (!pkg) {
        return response.notFound({ message: 'Tracking number not found' })
      }

      const existing = await PackageSubscription.query({ connection: routed.connectionName })
        .where('package_id', pkg.id)
        .where('channel', channel)
        .where('destination', destination)
        .first()

      if (existing) {
        if (!existing.active) {
          existing.active = true
          await existing.save()
        }

        return {
          subscription: {
            id: existing.id,
            channel: existing.channel,
            destination: existing.destination,
            active: existing.active,
          },
          unsubscribe_token: existing.unsubscribeToken,
        }
      }

      const unsubscribeToken = crypto.randomBytes(24).toString('hex')
      const subscription = await PackageSubscription.create(
        {
          tenantId: pkg.tenantId,
          packageId: pkg.id,
          channel,
          destination,
          unsubscribeToken,
          active: true,
        },
        { connection: routed.connectionName }
      )

      return {
        subscription: {
          id: subscription.id,
          channel: subscription.channel,
          destination: subscription.destination,
          active: subscription.active,
        },
        unsubscribe_token: subscription.unsubscribeToken,
      }
    }

    const pkg = await Package.query()
      .where('tracking_number', trackingNumber)
      .preload('tenant')
      .first()

    if (!pkg) {
      return response.notFound({ message: 'Tracking number not found' })
    }

    const existing = await PackageSubscription.query()
      .where('package_id', pkg.id)
      .where('channel', channel)
      .where('destination', destination)
      .first()

    if (existing) {
      if (!existing.active) {
        existing.active = true
        await existing.save()
      }

      return {
        subscription: {
          id: existing.id,
          channel: existing.channel,
          destination: existing.destination,
          active: existing.active,
        },
        unsubscribe_token: existing.unsubscribeToken,
      }
    }

    const unsubscribeToken = crypto.randomBytes(24).toString('hex')

    const subscription = await PackageSubscription.create({
      tenantId: pkg.tenantId,
      packageId: pkg.id,
      channel,
      destination,
      unsubscribeToken,
      active: true,
    })

    return {
      subscription: {
        id: subscription.id,
        channel: subscription.channel,
        destination: subscription.destination,
        active: subscription.active,
      },
      unsubscribe_token: subscription.unsubscribeToken,
    }
  }

  async unsubscribe({ params, request, response }: HttpContext) {
    const trackingNumber = params.trackingNumber
    const token = String(request.input('token') ?? '').trim()

    if (!token) {
      return response.badRequest({ message: 'Token manquant' })
    }

    const routed = await TrackingRouterService.resolveTenantForTrackingNumber(trackingNumber)
    if (routed) {
      const pkg = await Package.query({ connection: routed.connectionName })
        .where('tracking_number', trackingNumber)
        .first()
      if (!pkg) {
        return response.notFound({ message: 'Tracking number not found' })
      }

      const subscription = await PackageSubscription.query({ connection: routed.connectionName })
        .where('package_id', pkg.id)
        .where('unsubscribe_token', token)
        .first()

      if (!subscription) {
        return response.notFound({ message: 'Souscription introuvable' })
      }

      if (subscription.active) {
        subscription.active = false
        await subscription.save()
      }

      return { ok: true }
    }

    const pkg = await Package.query().where('tracking_number', trackingNumber).first()
    if (!pkg) {
      return response.notFound({ message: 'Tracking number not found' })
    }

    const subscription = await PackageSubscription.query()
      .where('package_id', pkg.id)
      .where('unsubscribe_token', token)
      .first()

    if (!subscription) {
      return response.notFound({ message: 'Souscription introuvable' })
    }

    if (subscription.active) {
      subscription.active = false
      await subscription.save()
    }

    return { ok: true }
  }
}
