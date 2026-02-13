import type { HttpContext } from '@adonisjs/core/http'
import db from '@adonisjs/lucid/services/db'
import ExcelJS from 'exceljs'
import PDFDocument from 'pdfkit'

function normalizeNumber(value: any): number {
  const n = typeof value === 'string' ? Number(value) : typeof value === 'number' ? value : 0
  return Number.isFinite(n) ? n : 0
}

export default class AdminExportsController {
  private buildBaseQuery(connection: ReturnType<typeof db.connection>, tenantId: number, filters: any) {
    const q = connection.from('packages').where('tenant_id', tenantId).orderBy('updated_at', 'desc')
    if (filters.status) q.andWhere('status', filters.status)
    if (filters.payment_status) q.andWhere('payment_status', filters.payment_status)
    if (filters.from) q.andWhere('created_at', '>=', filters.from)
    if (filters.to) q.andWhere('created_at', '<=', filters.to)
    return q
  }

  async packagesCsv({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) return response.serviceUnavailable({ message: 'Tenant database unavailable' })

    const connection = db.connection(tenantDb.connectionName)
    const rows = await this.buildBaseQuery(connection, tenantDb.tenantId, request.qs()).limit(5000)

    const header = ['tracking_number', 'status', 'weight_kg', 'payment_status', 'amount_due', 'amount_paid', 'created_at']
    const lines = [header.join(',')]
    for (const r of rows as any[]) {
      const values = [
        r.tracking_number,
        r.status,
        r.weight_kg,
        r.payment_status,
        r.amount_due,
        r.amount_paid,
        r.created_at,
      ].map((v) => `"${String(v ?? '').replaceAll('"', '""')}"`)
      lines.push(values.join(','))
    }

    response.header('content-type', 'text/csv; charset=utf-8')
    response.header('content-disposition', 'attachment; filename="packages.csv"')
    return response.send(lines.join('\n'))
  }

  async packagesXlsx({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) return response.serviceUnavailable({ message: 'Tenant database unavailable' })

    const connection = db.connection(tenantDb.connectionName)
    const rows = await this.buildBaseQuery(connection, tenantDb.tenantId, request.qs()).limit(5000)

    const workbook = new ExcelJS.Workbook()
    const sheet = workbook.addWorksheet('Packages')
    sheet.columns = [
      { header: 'Tracking', key: 'tracking_number', width: 24 },
      { header: 'Status', key: 'status', width: 14 },
      { header: 'Weight (kg)', key: 'weight_kg', width: 12 },
      { header: 'Payment', key: 'payment_status', width: 14 },
      { header: 'Amount Due', key: 'amount_due', width: 14 },
      { header: 'Amount Paid', key: 'amount_paid', width: 14 },
      { header: 'Created At', key: 'created_at', width: 22 },
    ]

    for (const r of rows as any[]) {
      sheet.addRow({
        tracking_number: r.tracking_number,
        status: r.status,
        weight_kg: normalizeNumber(r.weight_kg),
        payment_status: r.payment_status,
        amount_due: normalizeNumber(r.amount_due),
        amount_paid: normalizeNumber(r.amount_paid),
        created_at: r.created_at,
      })
    }

    const buffer = await workbook.xlsx.writeBuffer()
    response.header(
      'content-type',
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    )
    response.header('content-disposition', 'attachment; filename="packages.xlsx"')
    return response.send(Buffer.from(buffer))
  }

  async packagesPdf({ request, tenantDb, response }: HttpContext) {
    if (!tenantDb) return response.serviceUnavailable({ message: 'Tenant database unavailable' })

    const connection = db.connection(tenantDb.connectionName)
    const rows = await this.buildBaseQuery(connection, tenantDb.tenantId, request.qs()).limit(2000)

    const doc = new PDFDocument({ size: 'A4', margin: 40 })
    const chunks: Buffer[] = []

    const pdfBuffer = await new Promise<Buffer>((resolve, reject) => {
      doc.on('data', (c: any) => chunks.push(Buffer.isBuffer(c) ? c : Buffer.from(c)))
      doc.on('end', () => resolve(Buffer.concat(chunks)))
      doc.on('error', reject)

      doc.fontSize(18).text('Rapport Colis', { align: 'center' })
      doc.moveDown()
      doc.fontSize(10).text(`Export: ${new Date().toISOString()}`)
      doc.moveDown()

      for (const r of rows as any[]) {
        doc
          .fontSize(11)
          .text(`${r.tracking_number} | ${r.status} | ${r.weight_kg ?? ''}kg | ${r.payment_status ?? ''}`)
        doc.fontSize(9).fillColor('gray').text(`Créé: ${r.created_at ?? ''}`).fillColor('black')
        doc.moveDown(0.5)
      }

      doc.end()
    })

    response.header('content-type', 'application/pdf')
    response.header('content-disposition', 'attachment; filename="packages.pdf"')
    return response.send(pdfBuffer)
  }
}
