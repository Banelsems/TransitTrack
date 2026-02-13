import env from '#start/env'
import jsonwebtoken, { type SignOptions } from 'jsonwebtoken'

const jwt: typeof import('jsonwebtoken') = (jsonwebtoken as any).default ?? (jsonwebtoken as any)

export type AdminJwtPayload = {
  sub: string
  tenantId: number
  tenantSlug?: string
}

export function signAdminJwt(payload: AdminJwtPayload): string {
  const secret = env.get('JWT_SECRET', env.get('APP_KEY'))
  const expiresIn = env.get('JWT_EXPIRES_IN', '7d')

  return jwt.sign(payload, secret, { expiresIn: expiresIn as SignOptions['expiresIn'] })
}

export function verifyAdminJwt(token: string): AdminJwtPayload {
  const secret = env.get('JWT_SECRET', env.get('APP_KEY'))
  const decoded = jwt.verify(token, secret)

  if (!decoded || typeof decoded !== 'object') {
    throw new Error('Invalid token')
  }

  const { sub, tenantId, tenantSlug } = decoded as Record<string, unknown>
  if (typeof sub !== 'string' || typeof tenantId !== 'number') {
    throw new Error('Invalid token payload')
  }

  return { sub, tenantId, tenantSlug: typeof tenantSlug === 'string' ? tenantSlug : undefined }
}
