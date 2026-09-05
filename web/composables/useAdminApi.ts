export function useAdminApi() {
  const { apiBase, authHeaders } = useAdminAuth()

  function buildQuery(params: Record<string, any> = {}): string {
    const q = new URLSearchParams()
    for (const [k, v] of Object.entries(params)) {
      if (v !== undefined && v !== null && v !== '') q.set(k, String(v))
    }
    const str = q.toString()
    return str ? `?${str}` : ''
  }

  function adminFetch<T = any>(path: string, opts: any = {}) {
    return $fetch<T>(`${apiBase}/api/admin${path}`, {
      ...opts,
      headers: { ...authHeaders(), ...opts.headers },
    })
  }

  // ─── Shipments ──────────────────────────────────────────────────────────────
  const shipments = {
    list: (params: Record<string, any> = {}) =>
      adminFetch(`/shipments${buildQuery(params)}`),
    get: (id: number) =>
      adminFetch(`/shipments/${id}`),
    create: (data: Record<string, any>) =>
      adminFetch('/shipments', { method: 'POST', body: data }),
    update: (id: number, data: Record<string, any>) =>
      adminFetch(`/shipments/${id}`, { method: 'PATCH', body: data }),
    cancel: (id: number) =>
      adminFetch(`/shipments/${id}`, { method: 'DELETE' }),
    dispatch: (id: number, data?: Record<string, any>) =>
      adminFetch(`/shipments/${id}/dispatch`, { method: 'POST', body: data }),
  }

  // ─── Packages ───────────────────────────────────────────────────────────────
  const packages = {
    list: (params: Record<string, any> = {}) =>
      adminFetch(`/packages${buildQuery(params)}`),
    get: (id: number) =>
      adminFetch(`/packages/${id}`),
    update: (id: number, data: Record<string, any>) =>
      adminFetch(`/packages/${id}`, { method: 'PATCH', body: data }),
    updatePayment: (id: number, data: Record<string, any>) =>
      adminFetch(`/packages/${id}/payment`, { method: 'PATCH', body: data }),
    findByTracking: (trackingNumber: string) =>
      adminFetch(`/packages/by-tracking/${trackingNumber}`),
    addEvent: (id: number, data: Record<string, any>) =>
      adminFetch(`/packages/${id}/events`, { method: 'POST', body: data }),
    removeEvent: (id: number, eventId: number) =>
      adminFetch(`/packages/${id}/events/${eventId}`, { method: 'DELETE' }),
    label: (id: number) =>
      adminFetch(`/packages/${id}/label`),
  }

  // ─── Users / Staff ──────────────────────────────────────────────────────────
  const users = {
    list: (params: Record<string, any> = {}) =>
      adminFetch(`/users${buildQuery(params)}`),
    get: (id: number) =>
      adminFetch(`/users/${id}`),
    create: (data: Record<string, any>) =>
      adminFetch('/users', { method: 'POST', body: data }),
    update: (id: number, data: Record<string, any>) =>
      adminFetch(`/users/${id}`, { method: 'PATCH', body: data }),
    deactivate: (id: number) =>
      adminFetch(`/users/${id}`, { method: 'DELETE' }),
  }

  // ─── Support ────────────────────────────────────────────────────────────────
  const support = {
    listTickets: (params: Record<string, any> = {}) =>
      adminFetch(`/support/tickets${buildQuery(params)}`),
    getTicket: (id: number) =>
      adminFetch(`/support/tickets/${id}`),
    createTicket: (data: Record<string, any>) =>
      adminFetch('/support/tickets', { method: 'POST', body: data }),
    updateTicket: (id: number, data: Record<string, any>) =>
      adminFetch(`/support/tickets/${id}`, { method: 'PATCH', body: data }),
    addMessage: (ticketId: number, data: Record<string, any>) =>
      adminFetch(`/support/tickets/${ticketId}/messages`, { method: 'POST', body: data }),
  }

  // ─── System / Command Center ────────────────────────────────────────────────
  const system = {
    health: () =>
      adminFetch('/system/health'),
    auditLogs: (params: Record<string, any> = {}) =>
      adminFetch(`/system/audit-logs${buildQuery(params)}`),
    commandCenterSummary: () =>
      adminFetch('/command-center/summary'),
  }

  // ─── Dashboard ──────────────────────────────────────────────────────────────
  const dashboard = {
    summary: () =>
      adminFetch('/dashboard/summary'),
  }

  // ─── Reports & Exports ─────────────────────────────────────────────────────
  const reports = {
    packages: (params: Record<string, any> = {}) =>
      adminFetch(`/reports/packages${buildQuery(params)}`),
    exportCsv: () => `${apiBase}/api/admin/exports/packages.csv`,
    exportXlsx: () => `${apiBase}/api/admin/exports/packages.xlsx`,
    exportPdf: () => `${apiBase}/api/admin/exports/packages.pdf`,
  }

  // ─── Rates ──────────────────────────────────────────────────────────────────
  const rates = {
    list: () => adminFetch('/rates'),
    create: (data: Record<string, any>) =>
      adminFetch('/rates', { method: 'POST', body: data }),
    update: (id: number, data: Record<string, any>) =>
      adminFetch(`/rates/${id}`, { method: 'PATCH', body: data }),
  }

  // ─── Billing ────────────────────────────────────────────────────────────────
  const billing = {
    status: () => adminFetch('/billing/status'),
    checkout: (data: Record<string, any>) =>
      adminFetch('/billing/checkout', { method: 'POST', body: data }),
    portal: () => adminFetch('/billing/portal', { method: 'POST' }),
  }

  return {
    adminFetch,
    shipments,
    packages,
    users,
    support,
    system,
    dashboard,
    reports,
    rates,
    billing,
  }
}
