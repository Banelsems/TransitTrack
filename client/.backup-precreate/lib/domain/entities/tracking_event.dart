class TrackingEvent {
  final int id;
  final String status;
  final String? title;
  final String? description;
  final String? location;
  final DateTime occurredAt;

  TrackingEvent({
    required this.id,
    required this.status,
    this.title,
    this.description,
    this.location,
    required this.occurredAt,
  });
}
