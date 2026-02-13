import 'package:flutter_test/flutter_test.dart';
import 'package:transittrack_client/models/tracking_event_model.dart';

void main() {
  group('TrackingEventModel', () {
    const fullJson = {
      'id': 1,
      'status': 'IN_TRANSIT',
      'title': 'Colis en transit',
      'description': 'Le colis a quitté l\'entrepôt de Guangzhou.',
      'location': 'Guangzhou, Chine',
      'occurred_at': '2024-06-15T10:30:00Z',
    };

    const minimalJson = {
      'id': 2,
      'status': 'CREATED',
      'title': null,
      'description': null,
      'location': null,
      'occurred_at': '2024-06-14T08:00:00Z',
    };

    test('fromJson crée un modèle complet', () {
      final model = TrackingEventModel.fromJson(fullJson);

      expect(model.id, 1);
      expect(model.status, 'IN_TRANSIT');
      expect(model.title, 'Colis en transit');
      expect(model.description, contains('Guangzhou'));
      expect(model.location, 'Guangzhou, Chine');
      expect(model.occurredAt, DateTime.utc(2024, 6, 15, 10, 30));
    });

    test('fromJson crée un modèle minimal (champs optionnels null)', () {
      final model = TrackingEventModel.fromJson(minimalJson);

      expect(model.id, 2);
      expect(model.status, 'CREATED');
      expect(model.title, isNull);
      expect(model.description, isNull);
      expect(model.location, isNull);
      expect(model.occurredAt, DateTime.utc(2024, 6, 14, 8, 0));
    });

    test('toJson sérialise correctement', () {
      final model = TrackingEventModel.fromJson(fullJson);
      final json = model.toJson();

      expect(json['id'], 1);
      expect(json['status'], 'IN_TRANSIT');
      expect(json['title'], 'Colis en transit');
      expect(json['occurred_at'], contains('2024-06-15'));
    });

    test('toJson round-trip préserve les données', () {
      final original = TrackingEventModel.fromJson(fullJson);
      final json = original.toJson();
      final restored = TrackingEventModel.fromJson(json);

      expect(restored.id, original.id);
      expect(restored.status, original.status);
      expect(restored.title, original.title);
      expect(restored.description, original.description);
      expect(restored.location, original.location);
      expect(restored.occurredAt, original.occurredAt);
    });

    test('fromJson parse différents formats ISO 8601', () {
      final withOffset = TrackingEventModel.fromJson({
        ...minimalJson,
        'occurred_at': '2024-06-15T10:30:00+02:00',
      });
      expect(withOffset.occurredAt.hour, isNotNull);

      final withMillis = TrackingEventModel.fromJson({
        ...minimalJson,
        'occurred_at': '2024-06-15T10:30:00.123Z',
      });
      expect(withMillis.occurredAt.millisecond, 123);
    });

    test('equality basée sur id', () {
      final a = TrackingEventModel.fromJson(fullJson);
      final b = TrackingEventModel.fromJson(fullJson);
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
    });

    test('inequality pour des ids différents', () {
      final a = TrackingEventModel.fromJson(fullJson);
      final b = TrackingEventModel.fromJson({...fullJson, 'id': 99});
      expect(a, isNot(equals(b)));
    });

    test('toString retourne une représentation lisible', () {
      final model = TrackingEventModel.fromJson(fullJson);
      expect(model.toString(), contains('IN_TRANSIT'));
      expect(model.toString(), contains('id: 1'));
    });
  });
}
