import 'package:flutter_test/flutter_test.dart';
import 'package:transittrack_client/models/package_model.dart';

void main() {
  group('PackageModel', () {
    const sampleJson = {
      'id': 1,
      'tracking_number': 'TRK-123456',
      'status': 'IN_TRANSIT',
      'description': 'Électronique',
      'weight_kg': 2.5,
      'tenant': null,
    };

    const sampleJsonWithTenant = {
      'id': 2,
      'tracking_number': 'TRK-789',
      'status': 'DELIVERED',
      'description': null,
      'weight_kg': null,
      'tenant': {
        'id': 10,
        'name': 'Express Cargo',
        'slug': 'express-cargo',
        'brand_color': '#2563EB',
        'logo_url': null,
        'description': null,
        'whatsapp_number': null,
        'address_china': null,
        'address_local': null,
      },
    };

    test('fromJson crée un modèle correct sans tenant', () {
      final model = PackageModel.fromJson(sampleJson);

      expect(model.id, 1);
      expect(model.trackingNumber, 'TRK-123456');
      expect(model.status, 'IN_TRANSIT');
      expect(model.description, 'Électronique');
      expect(model.weightKg, 2.5);
      expect(model.tenant, isNull);
    });

    test('fromJson crée un modèle correct avec tenant', () {
      final model = PackageModel.fromJson(sampleJsonWithTenant);

      expect(model.id, 2);
      expect(model.trackingNumber, 'TRK-789');
      expect(model.status, 'DELIVERED');
      expect(model.description, isNull);
      expect(model.weightKg, isNull);
      expect(model.tenant, isNotNull);
      expect(model.tenant!.name, 'Express Cargo');
      expect(model.tenant!.slug, 'express-cargo');
    });

    test('toJson sérialise correctement', () {
      final model = PackageModel.fromJson(sampleJson);
      final json = model.toJson();

      expect(json['id'], 1);
      expect(json['tracking_number'], 'TRK-123456');
      expect(json['status'], 'IN_TRANSIT');
      expect(json['description'], 'Électronique');
      expect(json['weight_kg'], 2.5);
      expect(json['tenant'], isNull);
    });

    test('toJson round-trip avec tenant', () {
      final model = PackageModel.fromJson(sampleJsonWithTenant);
      final json = model.toJson();
      final restored = PackageModel.fromJson(json);

      expect(restored.id, model.id);
      expect(restored.trackingNumber, model.trackingNumber);
      expect(restored.status, model.status);
      expect(restored.tenant?.slug, model.tenant?.slug);
    });

    test('fromJson gère weight_kg comme int', () {
      final json = {
        'id': 3,
        'tracking_number': 'TRK-INT',
        'status': 'CREATED',
        'description': null,
        'weight_kg': 5,
        'tenant': null,
      };
      final model = PackageModel.fromJson(json);
      expect(model.weightKg, 5.0);
    });

    test('equality basée sur id et trackingNumber', () {
      final a = PackageModel.fromJson(sampleJson);
      final b = PackageModel.fromJson(sampleJson);
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('inequality pour des ids différents', () {
      final a = PackageModel.fromJson(sampleJson);
      final b = PackageModel.fromJson({...sampleJson, 'id': 99});
      expect(a, isNot(equals(b)));
    });

    test('toString retourne une représentation lisible', () {
      final model = PackageModel.fromJson(sampleJson);
      expect(
        model.toString(),
        'PackageModel(id: 1, tracking: TRK-123456, status: IN_TRANSIT)',
      );
    });
  });
}
