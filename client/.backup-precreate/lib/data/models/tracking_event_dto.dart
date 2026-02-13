import '../../domain/entities/tracking_event.dart';

class TrackingEventDto {
  final int id;
  final String status;
  final String? title;
  final String? description;
  final String? location;
  final String occurred_at;

  TrackingEventDto({
    required this.id,
    required this.status,
    this.title,
    this.description,
    this.location,
    required this.occurred_at,
  });

  factory TrackingEventDto.fromJson(Map<String, dynamic> json) {
    return TrackingEventDto(
      id: json['id'],
      status: json['status'],
      title: json['title'],
      description: json['description'],
      location: json['location'],
      occurred_at: json['occurred_at'],
    );
  }

  TrackingEvent toEntity() {
    return TrackingEvent(
      id: id,
      status: status,
      title: title,
      description: description,
      location: location,
      occurredAt: DateTime.parse(occurred_at),
    );
  }
}
