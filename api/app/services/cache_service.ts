import env from '#start/env'
import { Redis as RedisConstructor } from 'ioredis'
import type { Redis } from 'ioredis'

type CacheValue = string

export default class CacheService {
  private static redis: Redis | null = null
  private static memory = new Map<string, { value: CacheValue; expiresAt: number }>()
  private static memoryCounters = new Map<string, { count: number; expiresAt: number }>()

  private static getRedis(): Redis | null {
    if (this.redis) return this.redis
    const url = env.get('REDIS_URL', '')
    if (!url) return null
    this.redis = new RedisConstructor(url, { maxRetriesPerRequest: 1 })
    return this.redis
  }

  static async get(key: string): Promise<CacheValue | null> {
    const redis = this.getRedis()
    if (redis) {
      const value = await redis.get(key)
      return value ?? null
    }

    const entry = this.memory.get(key)
    if (!entry) return null
    if (Date.now() > entry.expiresAt) {
      this.memory.delete(key)
      return null
    }
    return entry.value
  }

  static async set(key: string, value: CacheValue, ttlSeconds: number): Promise<void> {
    const redis = this.getRedis()
    if (redis) {
      await redis.set(key, value, 'EX', ttlSeconds)
      return
    }
    this.memory.set(key, { value, expiresAt: Date.now() + ttlSeconds * 1000 })
  }

  static async incr(key: string, ttlSeconds: number): Promise<number> {
    const redis = this.getRedis()
    if (redis) {
      const count = await redis.incr(key)
      if (count === 1) {
        await redis.expire(key, ttlSeconds)
      }
      return count
    }

    const now = Date.now()
    const entry = this.memoryCounters.get(key)
    if (!entry || now > entry.expiresAt) {
      this.memoryCounters.set(key, { count: 1, expiresAt: now + ttlSeconds * 1000 })
      return 1
    }

    entry.count += 1
    return entry.count
  }
}
