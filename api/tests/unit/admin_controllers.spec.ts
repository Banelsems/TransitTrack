import { test } from '@japa/runner'

/**
 * Unit tests for admin controller route handlers.
 *
 * These tests verify that the controller methods exist and have the
 * expected shape. Integration tests with a real DB are out of scope
 * for this unit suite — they require Japa functional test groups
 * with a seeded tenant database.
 */

test.group('AdminShipmentsController', () => {
  test('module exports a class with expected methods', async ({ assert }) => {
    const mod = await import('#controllers/admin_shipments_controller')
    const Controller = mod.default
    assert.isFunction(Controller)
    const instance = new Controller()
    assert.isFunction(instance.index)
    assert.isFunction(instance.show)
    assert.isFunction(instance.store)
    assert.isFunction(instance.update)
    assert.isFunction(instance.destroy)
    assert.isFunction(instance.dispatch)
  })
})

test.group('AdminPackagesController', () => {
  test('module exports a class with expected methods', async ({ assert }) => {
    const mod = await import('#controllers/admin_packages_controller')
    const Controller = mod.default
    assert.isFunction(Controller)
    const instance = new Controller()
    assert.isFunction(instance.index)
    assert.isFunction(instance.show)
    assert.isFunction(instance.update)
    assert.isFunction(instance.addEvent)
    assert.isFunction(instance.removeEvent)
    assert.isFunction(instance.label)
  })
})

test.group('AdminUsersController', () => {
  test('module exports a class with expected methods', async ({ assert }) => {
    const mod = await import('#controllers/admin_users_controller')
    const Controller = mod.default
    assert.isFunction(Controller)
    const instance = new Controller()
    assert.isFunction(instance.index)
    assert.isFunction(instance.show)
    assert.isFunction(instance.store)
    assert.isFunction(instance.update)
    assert.isFunction(instance.destroy)
  })
})

test.group('AdminSupportController', () => {
  test('module exports a class with expected methods', async ({ assert }) => {
    const mod = await import('#controllers/admin_support_controller')
    const Controller = mod.default
    assert.isFunction(Controller)
    const instance = new Controller()
    assert.isFunction(instance.index)
    assert.isFunction(instance.show)
    assert.isFunction(instance.store)
    assert.isFunction(instance.update)
    assert.isFunction(instance.addMessage)
  })
})

test.group('SuperAdminTenantsController', () => {
  test('module exports a class with expected methods', async ({ assert }) => {
    const mod = await import('#controllers/super_admin_tenants_controller')
    const Controller = mod.default
    assert.isFunction(Controller)
    const instance = new Controller()
    assert.isFunction(instance.index)
    assert.isFunction(instance.show)
    assert.isFunction(instance.store)
    assert.isFunction(instance.update)
    assert.isFunction(instance.metrics)
  })
})

test.group('AdminSystemController', () => {
  test('module exports a class with expected methods', async ({ assert }) => {
    const mod = await import('#controllers/admin_system_controller')
    const Controller = mod.default
    assert.isFunction(Controller)
    const instance = new Controller()
    assert.isFunction(instance.health)
    assert.isFunction(instance.auditLogs)
    assert.isFunction(instance.commandCenterSummary)
  })
})

test.group('AdminTestimonialsController', () => {
  test('module exports a class with metrics method', async ({ assert }) => {
    const mod = await import('#controllers/admin_testimonials_controller')
    const Controller = mod.default
    assert.isFunction(Controller)
    const instance = new Controller()
    assert.isFunction(instance.metrics)
  })
})
