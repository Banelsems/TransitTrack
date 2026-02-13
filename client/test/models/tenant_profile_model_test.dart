import 'package:flutter_test/flutter_test.dart';
import 'package:transittrack_client/models/tenant_profile_model.dart';

void main() {
  group('TenantProfileModel', () {
    const fullJson = {
      'id': 10,
      'name': 'Express Cargo',
      'slug': 'express-cargo',
      'brand_color': '#2563EB',
      'logo_url': 'https://example.com/logo.png',
      'description': 'Transport maritime et aérien',
      'whatsapp_number': '+33612345678',
      'address_china': '123 Guangzhou, China',
      'address_local': '456 Paris, France',
    };

    const minimalJson = {
      'id': 20,
      'name': 'Mini Transit',
      'slug': 'mini-transit',
      'brand_color': null,
      'logo_url': null,
      'description': null,
      'whatsapp_number': null,
      'address_china': null,
      'address_local': null,
    };

    test('fromJson crée un modèle complet', () {
      final model = TenantProfileModel.fromJson(fullJson);

      expect(model.id, 10);
      expect(model.name, 'Express Cargo');
      expect(model.slug, 'express-cargo');
      expect(model.brandColor, '#2563EB');
      expect(model.logoUrl, 'https://example.com/logo.png');
      expect(model.description, 'Transport maritime et aérien');
      expect(model.whatsappNumber, '+33612345678');
      expect(model.addressChina, '123 Guangzhou, China');
      expect(model.addressLocal, '456 Paris, France');
    });

    test('fromJson crée un modèle minimal (champs optionnels null)', () {
      final model = TenantProfileModel.fromJson(minimalJson);

      expect(model.id, 20);
      expect(model.name, 'Mini Transit');
      expect(model.slug, 'mini-transit');
      expect(model.brandColor, isNull);
      expect(model.logoUrl, isNull);
      expect(model.description, isNull);
      expect(model.whatsappNumber, isNull);
      expect(model.addressChina, isNull);
      expect(model.addressLocal, isNull);
    });

    test('toJson sérialise tous les champs', () {
      final model = TenantProfileModel.fromJson(fullJson);
      final json = model.toJson();

      expect(json['id'], 10);
      expect(json['name'], 'Express Cargo');
      expect(json['slug'], 'express-cargo');
      expect(json['brand_color'], '#2563EB');
      expect(json['logo_url'], 'https://example.com/logo.png');
      expect(json['whatsapp_number'], '+33612345678');
    });

    test('toJson round-trip préserve les données', () {
      final original = TenantProfileModel.fromJson(fullJson);
      final json = original.toJson();
      final restored = TenantProfileModel.fromJson(json);

      expect(restored.id, original.id);
      expect(restored.name, original.name);
      expect(restored.slug, original.slug);
      expect(restored.brandColor, original.brandColor);
      expect(restored.logoUrl, original.logoUrl);
      expect(restored.description, original.description);
      expect(restored.whatsappNumber, original.whatsappNumber);
      expect(restored.addressChina, original.addressChina);
      expect(restored.addressLocal, original.addressLocal);
    });

    test('equality basée sur id et slug', () {
      final a = TenantProfileModel.fromJson(fullJson);
      final b = TenantProfileModel.fromJson(fullJson);
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('inequality pour des slugs différents', () {
      final a = TenantProfileModel.fromJson(fullJson);
      final b = TenantProfileModel.fromJson({...fullJson, 'slug': 'other'});
      expect(a, isNot(equals(b)));
    });

    test('toString retourne une représentation lisible', () {
      final model = TenantProfileModel.fromJson(fullJson);
      expect(
        model.toString(),
        'TenantProfileModel(id: 10, name: Express Cargo, slug: express-cargo)',
      );
    });
  });
}
