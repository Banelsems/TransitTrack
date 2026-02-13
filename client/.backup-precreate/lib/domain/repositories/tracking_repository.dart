import '../entities/package.dart';
import '../entities/tracking_event.dart';
import '../entities/tenant_profile.dart';

abstract class TrackingRepository {
  Future<({Package package, List<TrackingEvent> events})> trackPackage(String trackingNumber);
  Future<TenantProfile> getTenantProfile(String slug);
}
