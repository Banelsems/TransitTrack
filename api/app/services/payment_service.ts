import { DateTime } from 'luxon'
import Payment from '#models/payment'
import Plan from '#models/plan'
import PaymentMethod from '#models/payment_method'
import CustomPaymentProvider from '#models/custom_payment_provider'
import PaymentProofFile from '#models/payment_proof_file'
import Tenant from '#models/tenant'
import User from '#models/user'
import hash from '@adonisjs/core/services/hash'

export async function getActivePaymentMethods() {
  return PaymentMethod.query()
    .where('is_active', true)
    .orderBy('display_order', 'asc')
}

export async function getActiveCustomProviders() {
  return CustomPaymentProvider.query()
    .where('is_active', true)
    .orderBy('display_order', 'asc')
}

export async function initiatePayment(params: {
  userId?: number
  planId: number
  paymentMethodId: number
  customProviderId?: number
  billingCycle: 'monthly' | 'yearly'
  userEmail: string
  userName: string
  companyName?: string
}) {
  const plan = await Plan.findOrFail(params.planId)
  const method = await PaymentMethod.findOrFail(params.paymentMethodId)

  const amount = params.billingCycle === 'yearly' && plan.priceYearly
    ? plan.priceYearly
    : plan.priceMonthly

  const payment = await Payment.create({
    userId: params.userId ?? null,
    planId: params.planId,
    paymentMethodId: params.paymentMethodId,
    customProviderId: params.customProviderId ?? null,
    amount,
    currency: plan.currency,
    billingCycle: params.billingCycle,
    status: method.requiresValidation ? 'pending' : 'processing',
    userEmail: params.userEmail,
    userName: params.userName,
    companyName: params.companyName ?? null,
  })

  return payment
}

export async function submitProof(paymentId: number, proofData: {
  transactionRef?: string
  paymentDate?: string
  paymentTime?: string
  notes?: string
  fileUrl?: string
  fileName?: string
  fileType?: string
  fileSize?: number
}) {
  const payment = await Payment.findOrFail(paymentId)

  payment.status = 'awaiting_validation'
  payment.proofSubmittedAt = DateTime.now()
  payment.proofData = {
    transactionRef: proofData.transactionRef,
    paymentDate: proofData.paymentDate,
    paymentTime: proofData.paymentTime,
    notes: proofData.notes,
  }

  if (proofData.fileUrl) {
    payment.proofFileUrl = proofData.fileUrl

    await PaymentProofFile.create({
      paymentId: payment.id,
      fileUrl: proofData.fileUrl,
      fileName: proofData.fileName ?? null,
      fileType: proofData.fileType ?? null,
      fileSize: proofData.fileSize ?? null,
    })
  }

  await payment.save()
  return payment
}

export async function validatePayment(paymentId: number, adminId: number, notes?: string) {
  const payment = await Payment.query()
    .where('id', paymentId)
    .preload('plan')
    .firstOrFail()

  // Create tenant
  const slug = generateSlug(payment.companyName || payment.userName || `tenant-${payment.id}`)

  const tenant = await Tenant.create({
    name: payment.companyName || payment.userName || 'Mon entreprise',
    slug,
    isDemo: false,
    suspended: false,
    planId: payment.planId,
  })

  // Create admin user for the tenant
  const user = await User.create({
    tenantId: tenant.id,
    fullName: payment.userName,
    email: payment.userEmail!,
    password: await hash.make(generateTempPassword()),
    role: 'ADMIN',
    isActive: true,
  })

  payment.status = 'completed'
  payment.tenantId = tenant.id
  payment.userId = user.id
  payment.validatedBy = adminId
  payment.validatedAt = DateTime.now()
  payment.validationNotes = notes ?? null
  payment.completedAt = DateTime.now()
  await payment.save()

  return { payment, tenant, user }
}

export async function rejectPayment(paymentId: number, adminId: number, reason: string) {
  const payment = await Payment.findOrFail(paymentId)

  payment.status = 'failed'
  payment.validatedBy = adminId
  payment.validatedAt = DateTime.now()
  payment.rejectionReason = reason
  await payment.save()

  return payment
}

export async function cancelPayment(paymentId: number, userId: number) {
  const payment = await Payment.findOrFail(paymentId)

  if (payment.userId !== userId) {
    throw new Error('Unauthorized')
  }

  if (!['pending', 'awaiting_validation'].includes(payment.status)) {
    throw new Error('Cannot cancel this payment')
  }

  payment.status = 'cancelled'
  await payment.save()

  return payment
}

export async function getUserPayments(userId: number) {
  return Payment.query()
    .where('user_id', userId)
    .preload('plan')
    .preload('paymentMethod')
    .orderBy('created_at', 'desc')
}

export async function getPendingPayments() {
  return Payment.query()
    .whereIn('status', ['pending', 'awaiting_validation'])
    .preload('plan')
    .preload('paymentMethod')
    .preload('proofFiles')
    .orderBy('created_at', 'asc')
}

export async function getAllPayments(options: {
  page: number
  limit: number
  status?: string
}) {
  const query = Payment.query()
    .preload('plan')
    .preload('paymentMethod')
    .orderBy('created_at', 'desc')

  if (options.status) {
    query.where('status', options.status)
  }

  return query.paginate(options.page, options.limit)
}

function generateSlug(name: string): string {
  return name
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')
    .substring(0, 60)
    + '-' + Math.random().toString(36).substring(2, 6)
}

function generateTempPassword(): string {
  return 'Tt' + Math.random().toString(36).substring(2, 10) + '!'
}
