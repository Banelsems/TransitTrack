import Tenant from '#models/tenant'
import Package from '#models/package'
import TrackingEvent from '#models/tracking_event'
import User from '#models/user'
import hash from '@adonisjs/core/services/hash'
import { DateTime } from 'luxon'

type PackageStatus = 'CREATED' | 'IN_TRANSIT' | 'ARRIVED' | 'DELIVERED' | 'CANCELLED'

interface DemoPackageDef {
  trackingNumber: string
  type: string
  status: PackageStatus
  origin: string
  destination: string
  carrier: string
  description: string
}

const DEMO_TRACKING_NUMBERS: DemoPackageDef[] = [
  {
    trackingNumber: 'DEMO-001-EN',
    type: 'sea',
    status: 'IN_TRANSIT',
    origin: 'Shanghai, Chine',
    destination: 'Le Havre, France',
    carrier: 'Maersk Line',
    description: 'En transit maritime - Mi-parcours',
  },
  {
    trackingNumber: 'DEMO-002-LIV',
    type: 'air',
    status: 'DELIVERED',
    origin: 'Dubai, UAE',
    destination: 'Paris CDG, France',
    carrier: 'Emirates SkyCargo',
    description: 'Livré hier',
  },
  {
    trackingNumber: 'DEMO-003-RET',
    type: 'road',
    status: 'IN_TRANSIT',
    origin: 'Casablanca, Maroc',
    destination: 'Marseille, France',
    carrier: 'TransMed Logistics',
    description: 'Retardé - Problème douanier',
  },
  {
    trackingNumber: 'DEMO-004-ARR',
    type: 'sea',
    status: 'IN_TRANSIT',
    origin: 'Singapour',
    destination: 'Rotterdam, Pays-Bas',
    carrier: 'CMA CGM',
    description: 'Arrivée imminente (demain)',
  },
  {
    trackingNumber: 'DEMO-005-BLO',
    type: 'air',
    status: 'ARRIVED',
    origin: 'Lagos, Nigeria',
    destination: 'Bruxelles, Belgique',
    carrier: 'DHL Aviation',
    description: 'Bloqué - Documents manquants',
  },
  {
    trackingNumber: 'DEMO-006-ATT',
    type: 'sea',
    status: 'CREATED',
    origin: 'Hong Kong',
    destination: 'Anvers, Belgique',
    carrier: 'Evergreen Marine',
    description: 'En attente de prise en charge',
  },
]

const DEMO_ACCOUNTS = [
  {
    tenantName: 'TransitTrack Demo',
    tenantSlug: 'demo',
    email: 'demo@transittrack.com',
    password: 'demo123456',
    fullName: 'Jean Dupont',
    description: 'Transitaire généraliste avec expéditions mixtes (air, mer, route)',
  },
  {
    tenantName: 'CargoExpress',
    tenantSlug: 'cargo',
    email: 'cargo@transittrack.com',
    password: 'cargo123456',
    fullName: 'Marie Martin',
    description: 'Spécialiste fret maritime international',
  },
  {
    tenantName: 'AirFreight',
    tenantSlug: 'air',
    email: 'air@transittrack.com',
    password: 'air123456',
    fullName: 'Pierre Durand',
    description: 'Transport aérien express',
  },
]

export function getDemoTrackingNumbers() {
  return DEMO_TRACKING_NUMBERS.map((t) => ({
    tracking_number: t.trackingNumber,
    type: t.type,
    status: t.status,
    origin: t.origin,
    destination: t.destination,
    description: t.description,
  }))
}

export function getDemoAccounts() {
  return DEMO_ACCOUNTS.map((a) => ({
    tenant_name: a.tenantName,
    tenant_slug: a.tenantSlug,
    email: a.email,
    password: a.password,
    full_name: a.fullName,
    description: a.description,
  }))
}

export async function getDemoTenant() {
  return Tenant.query().where('slug', 'demo').where('is_demo', true).first()
}

export async function seedDemoData() {
  for (const account of DEMO_ACCOUNTS) {
    let tenant = await Tenant.query().where('slug', account.tenantSlug).first()

    if (!tenant) {
      tenant = await Tenant.create({
        name: account.tenantName,
        slug: account.tenantSlug,
        description: account.description,
        isDemo: true,
        suspended: false,
        brandColor: '#6366f1',
      })
    }

    const existingUser = await User.query().where('email', account.email).first()

    if (!existingUser) {
      await User.create({
        tenantId: tenant.id,
        email: account.email,
        password: await hash.make(account.password),
        fullName: account.fullName,
        role: 'ADMIN',
        isActive: true,
      })
    }
  }

  const demoTenant = await Tenant.query().where('slug', 'demo').firstOrFail()

  for (const pkg of DEMO_TRACKING_NUMBERS) {
    const existing = await Package.query()
      .where('tenant_id', demoTenant.id)
      .where('tracking_number', pkg.trackingNumber)
      .first()

    if (existing) continue

    const newPkg = await Package.create({
      tenantId: demoTenant.id,
      trackingNumber: pkg.trackingNumber,
      status: pkg.status,
      description: `${pkg.carrier} — ${pkg.origin} → ${pkg.destination}`,
    })

    await createDemoEvents(demoTenant.id, newPkg.id, pkg)
  }

  return { success: true, message: 'Demo data seeded successfully' }
}

async function createDemoEvents(tenantId: number, packageId: number, pkg: DemoPackageDef) {
  const now = DateTime.now()

  interface EventDef {
    status: PackageStatus
    title: string
    description: string
    location: string
    occurredAt: DateTime
  }

  const events: EventDef[] = []

  switch (pkg.status) {
    case 'IN_TRANSIT':
      events.push(
        { status: 'CREATED', title: 'Colis enregistré', description: 'Colis pris en charge', location: pkg.origin, occurredAt: now.minus({ days: 10 }) },
        { status: 'CREATED', title: 'Collecté', description: "Colis collecté chez l'expéditeur", location: pkg.origin, occurredAt: now.minus({ days: 9 }) },
        { status: 'IN_TRANSIT', title: 'En transit', description: `Départ de ${pkg.origin}`, location: pkg.origin, occurredAt: now.minus({ days: 8 }) },
        { status: 'IN_TRANSIT', title: 'En route', description: 'Transport en cours', location: 'En route', occurredAt: now.minus({ days: 5 }) },
      )
      break

    case 'DELIVERED':
      events.push(
        { status: 'CREATED', title: 'Colis enregistré', description: 'Colis pris en charge', location: pkg.origin, occurredAt: now.minus({ days: 5 }) },
        { status: 'CREATED', title: 'Collecté', description: 'Colis collecté', location: pkg.origin, occurredAt: now.minus({ days: 4 }) },
        { status: 'IN_TRANSIT', title: 'En transit', description: `Départ de ${pkg.origin}`, location: pkg.origin, occurredAt: now.minus({ days: 3 }) },
        { status: 'ARRIVED', title: 'Arrivé', description: `Arrivé à ${pkg.destination}`, location: pkg.destination, occurredAt: now.minus({ days: 2 }) },
        { status: 'ARRIVED', title: 'Dédouanement', description: 'Dédouanement terminé', location: pkg.destination, occurredAt: now.minus({ days: 1, hours: 12 }) },
        { status: 'DELIVERED', title: 'Livré', description: 'Colis livré au destinataire', location: pkg.destination, occurredAt: now.minus({ days: 1 }) },
      )
      break

    case 'ARRIVED':
      events.push(
        { status: 'CREATED', title: 'Colis enregistré', description: 'Colis pris en charge', location: pkg.origin, occurredAt: now.minus({ days: 4 }) },
        { status: 'IN_TRANSIT', title: 'En transit', description: `Départ de ${pkg.origin}`, location: pkg.origin, occurredAt: now.minus({ days: 3 }) },
        { status: 'ARRIVED', title: 'Arrivé', description: `Arrivé à ${pkg.destination}`, location: pkg.destination, occurredAt: now.minus({ days: 2 }) },
        { status: 'ARRIVED', title: 'En attente', description: 'Documents manquants — Action requise', location: pkg.destination, occurredAt: now.minus({ days: 1 }) },
      )
      break

    case 'CREATED':
      events.push(
        { status: 'CREATED', title: 'Colis enregistré', description: 'En attente de prise en charge', location: pkg.origin, occurredAt: now.minus({ days: 1 }) },
      )
      break
  }

  for (const event of events) {
    await TrackingEvent.create({
      tenantId,
      packageId,
      status: event.status,
      title: event.title,
      description: event.description,
      location: event.location,
      occurredAt: event.occurredAt,
    })
  }
}

export async function resetDemoData() {
  const demoTenants = await Tenant.query().where('is_demo', true)

  for (const tenant of demoTenants) {
    const packages = await Package.query().where('tenant_id', tenant.id)
    for (const pkg of packages) {
      await TrackingEvent.query().where('package_id', pkg.id).delete()
      await pkg.delete()
    }
  }

  return seedDemoData()
}
