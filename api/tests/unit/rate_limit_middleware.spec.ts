import { test } from '@japa/runner'
import RateLimitMiddleware from '#middleware/rate_limit_middleware'

test('rate limit middleware blocks after limit', async ({ assert }) => {
  const middleware = new RateLimitMiddleware()
  let nextCalls = 0

  const ctx: any = {
    request: {
      ip: () => '127.0.0.1',
      url: () => '/api/public/packages/ABC123',
    },
    response: {
      statusCode: 200,
      body: null as any,
      status(code: number) {
        this.statusCode = code
        return this
      },
      send(payload: any) {
        this.body = payload
        return this
      },
    },
  }

  for (let i = 0; i < 60; i++) {
    await middleware.handle(ctx, async () => {
      nextCalls += 1
    })
  }

  await middleware.handle(ctx, async () => {
    nextCalls += 1
  })

  assert.equal(nextCalls, 60)
  assert.equal(ctx.response.statusCode, 429)
  assert.deepEqual(ctx.response.body, { message: 'Too many requests' })
})

