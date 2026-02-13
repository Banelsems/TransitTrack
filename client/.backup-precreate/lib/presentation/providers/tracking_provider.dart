import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/tracking_repository_impl.dart';
import '../../domain/repositories/tracking_repository.dart';
import '../../domain/entities/package.dart';
import '../../domain/entities/tracking_event.dart';
import 'dio_provider.dart';

final trackingRepositoryProvider = Provider<TrackingRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return TrackingRepositoryImpl(dio);
});

final packageTrackingProvider = FutureProvider.family<({Package package, List<TrackingEvent> events}), String>((ref, trackingNumber) async {
  final repository = ref.watch(trackingRepositoryProvider);
  return repository.trackPackage(trackingNumber);
});

final tenantProfileProvider = FutureProvider.family((ref, String slug) async {
  final repository = ref.watch(trackingRepositoryProvider);
  return repository.getTenantProfile(slug);
});
