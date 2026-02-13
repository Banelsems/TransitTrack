import 'package:flutter_test/flutter_test.dart';
import 'package:transittrack_client/models/package_model.dart';
import 'package:transittrack_client/models/tracking_event_model.dart';
import 'package:transittrack_client/models/tracking_result.dart';

void main() {
  group('TrackingResult', () {
    final package = PackageModel.fromJson(const {
      'id': 1,
      'tracking_number': 'TRK-123',
      'status': 'IN_TRANSIT',
      'description': null,
      'weight_kg': null,
      'tenant': null,
    });

    final events = [
      TrackingEventModel.fromJson(const {
        'id': 1,
        'status': 'CREATED',
        'title': 'Colis créé',
        'description': null,
        'location': null,
        'occurred_at': '2024-06-14T08:00:00Z',
      }),
      TrackingEventModel.fromJson(const {
        'id': 2,
        'status': 'IN_TRANSIT',
        'title': 'En transit',
        'description': null,
        'location': 'Guangzhou',
        'occurred_at': '2024-06-15T10:00:00Z',
      }),
    ];

    test('construction avec fromCache=false', () {
      final result = TrackingResult(
        package: package,
        events: events,
        fromCache: false,
      );

      expect(result.package.trackingNumber, 'TRK-123');
      expect(result.events.length, 2);
      expect(result.fromCache, isFalse);
    });

    test('construction avec fromCache=true', () {
      final result = TrackingResult(
        package: package,
        events: events,
        fromCache: true,
      );

      expect(result.fromCache, isTrue);
    });

    test('construction avec liste d\'événements vide', () {
      final result = TrackingResult(
        package: package,
        events: const [],
        fromCache: false,
      );

      expect(result.events, isEmpty);
    });

    test('toString retourne une représentation lisible', () {
      final result = TrackingResult(
        package: package,
        events: events,
        fromCache: true,
      );

      final str = result.toString();
      expect(str, contains('TRK-123'));
      expect(str, contains('events: 2'));
      expect(str, contains('fromCache: true'));
    });
  });
}
