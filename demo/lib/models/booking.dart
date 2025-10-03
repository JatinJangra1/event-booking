import 'package:intl/intl.dart';

class Booking {
  final String id;
  final String eventType;
  final String city;
  final String status;
  final List<DateTime> eventDates;

  Booking({
    required this.id,
    required this.eventType,
    required this.city,
    required this.status,
    required this.eventDates,
  });
  
  String get formattedDates {
    if (eventDates.isEmpty) return 'No dates';
    final formatter = DateFormat('MMM d, yyyy');
    return eventDates.map((date) => formatter.format(date)).join(' & ');
  }

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['_id'],
      eventType: json['eventType'],
      city: json['city'],
      status: json['status'],
      eventDates: (json['eventDates'] as List)
          .map((dateStr) => DateTime.parse(dateStr))
          .toList(),
    );
  }
}

