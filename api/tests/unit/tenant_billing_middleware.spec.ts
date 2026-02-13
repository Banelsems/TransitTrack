import { test } from '@japa/runner'
import { isActiveSubscriptionStatus } from '#middleware/tenant_billing_middleware'

test('isActiveSubscriptionStatus returns true for active/trialing', async ({ assert }) => {
  assert.isTrue(isActiveSubscriptionStatus('active'))
  assert.isTrue(isActiveSubscriptionStatus('trialing'))
  assert.isFalse(isActiveSubscriptionStatus('canceled'))
  assert.isFalse(isActiveSubscriptionStatus('past_due'))
})
