import 'package:dio/dio.dart';
import '../../domain/entities/package.dart';
import '../../domain/entities/tracking_event.dart';
import '../../domain/entities/tenant_profile.dart';
import '../../domain/repositories/tracking_repository.dart';
import '../models/package_dto.dart';
import '../models/tracking_event_dto.dart';
import '../models/tenant_profile_dto.dart';

class TrackingRepositoryImpl implements TrackingRepository {
  final Dio _dio;

  TrackingRepositoryImpl(this._dio);

  @override
  Future<({Package package, List<TrackingEvent> events})> trackPackage(String trackingNumber) async {
    try {
      final response = await _dio.get('/api/public/packages/$trackingNumber');
      final data = response.data;
      
      final packageDto = PackageDto.fromJson(data['package']);
      final eventsDto = (data['events'] as List)
          .map((e) => TrackingEventDto.fromJson(e))
          .toList();

      return (
        package: packageDto.toEntity(),
        events: eventsDto.map((e) => e.toEntity()).toList(),
      );
    } catch (e) {
      // Handle DioError or other errors
      rethrow;
    }
  }

  @override
  Future<TenantProfile> getTenantProfile(String slug) async {
    try {
      final response = await _dio.get('/api/public/$slug/profile');
      final dto = TenantProfileDto.fromJson(response.data);
      return dto.toEntity();
    } catch (e) {
      rethrow;
    }
  }
}
