import { BaseSeeder } from '@adonisjs/lucid/seeders'
import PaymentMethod from '#models/payment_method'
import CustomPaymentProvider from '#models/custom_payment_provider'

export default class extends BaseSeeder {
  async run() {
    await PaymentMethod.updateOrCreateMany('code', [
      {
        name: 'Carte Visa/Mastercard',
        code: 'visa_card',
        type: 'card',
        provider: 'paypal',
        requiresValidation: false,
        isActive: true,
        displayOrder: 1,
      },
      {
        name: 'Alipay',
        code: 'alipay',
        type: 'digital_wallet',
        provider: 'alipay',
        requiresValidation: false,
        isActive: true,
        displayOrder: 2,
      },
      {
        name: 'WeChat Pay',
        code: 'wechat',
        type: 'digital_wallet',
        provider: 'wechat',
        requiresValidation: false,
        isActive: true,
        displayOrder: 3,
      },
      {
        name: 'Autre',
        code: 'other',
        type: 'manual',
        provider: null,
        requiresValidation: true,
        isActive: true,
        displayOrder: 4,
      },
    ])

    await CustomPaymentProvider.updateOrCreateMany('code', [
      {
        name: 'MTN Mobile Money',
        code: 'mtn_momo',
        phoneNumber: '+243 XXX XXX XXX',
        accountName: 'TransitTrack SARL',
        instructions: 'Envoyez le montant exact au numéro ci-dessus. Conservez le reçu de transaction.',
        isActive: true,
        displayOrder: 1,
      },
      {
        name: 'Orange Money',
        code: 'orange_money',
        phoneNumber: '+243 XXX XXX XXX',
        accountName: 'TransitTrack SARL',
        instructions: 'Envoyez le montant exact au numéro ci-dessus via Orange Money.',
        isActive: true,
        displayOrder: 2,
      },
      {
        name: 'Wave',
        code: 'wave',
        phoneNumber: '+221 XXX XXX XXX',
        accountName: 'TransitTrack SARL',
        instructions: 'Envoyez le montant exact au numéro ci-dessus via Wave.',
        isActive: true,
        displayOrder: 3,
      },
      {
        name: 'Virement bancaire',
        code: 'bank_transfer',
        phoneNumber: 'IBAN: FR76 XXXX XXXX XXXX',
        accountName: 'TransitTrack SARL',
        instructions: 'Effectuez un virement bancaire avec votre numéro de commande en référence.',
        isActive: true,
        displayOrder: 4,
      },
    ])
  }
}
