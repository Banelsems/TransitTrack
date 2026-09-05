import type { HttpContext } from '@adonisjs/core/http'
import SupportTicket from '#models/support_ticket'
import SupportMessage from '#models/support_message'
import { DateTime } from 'luxon'

export default class AdminSupportController {
  async index({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const page = request.input('page', 1)
    const limit = request.input('limit', 20)
    const status = request.input('status', '')
    const priority = request.input('priority', '')
    const assignee = request.input('assigned_to', '')

    let query = SupportTicket.query({ connection: tenantDb.connectionName })
      .where('tenant_id', tenantDb.tenantId)

    if (status) {
      query = query.where('status', status)
    }
    if (priority) {
      query = query.where('priority', priority)
    }
    if (assignee) {
      query = query.where('assigned_to', assignee)
    }

    const tickets = await query
      .preload('requester')
      .preload('assignee')
      .withCount('messages')
      .orderBy('created_at', 'desc')
      .paginate(page, limit)

    return response.ok(tickets)
  }

  async store({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const data = request.only([
      'requesterUserId', 'requesterEmail', 'subject', 'priority',
    ])

    const ticket = await SupportTicket.create(
      {
        ...data,
        tenantId: tenantDb.tenantId,
        status: 'OPEN' as const,
        priority: data.priority || 'MEDIUM',
      },
      { connection: tenantDb.connectionName }
    )

    const initialMessage = request.input('message')
    if (initialMessage) {
      await SupportMessage.create(
        {
          ticketId: ticket.id,
          authorUserId: data.requesterUserId || null,
          authorType: 'CUSTOMER' as const,
          body: initialMessage,
        },
        { connection: tenantDb.connectionName }
      )
    }

    return response.created(ticket)
  }

  async show({ tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const ticket = await SupportTicket.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .preload('requester')
      .preload('assignee')
      .preload('messages', (q) => {
        q.preload('author').orderBy('created_at', 'asc')
      })
      .firstOrFail()

    return response.ok(ticket)
  }

  async addMessage({ request, tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const ticket = await SupportTicket.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    const message = await SupportMessage.create(
      {
        ticketId: ticket.id,
        authorUserId: request.input('authorUserId') || null,
        authorType: request.input('authorType', 'AGENT'),
        body: request.input('body'),
      },
      { connection: tenantDb.connectionName }
    )

    if (ticket.status === 'OPEN' || ticket.status === 'WAITING') {
      ticket.status = 'IN_PROGRESS'
      await ticket.save()
    }

    return response.created(message)
  }

  async update({ request, tenantDb, response, params }: HttpContext) {
    if (!tenantDb) {
      return response.serviceUnavailable({ message: 'Tenant database unavailable' })
    }

    const ticket = await SupportTicket.query({ connection: tenantDb.connectionName })
      .where('id', params.id)
      .where('tenant_id', tenantDb.tenantId)
      .firstOrFail()

    const data = request.only(['status', 'priority', 'assignedTo'])

    if (data.status === 'RESOLVED' && ticket.status !== 'RESOLVED') {
      ticket.resolvedAt = DateTime.utc()
    }

    ticket.merge(data)
    await ticket.save()

    return response.ok(ticket)
  }
}
