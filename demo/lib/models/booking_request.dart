/// A data model class that represents the structure of a new booking request.
/// This class is used to gather data from the booking form and serialize it
/// into a JSON format suitable for the backend API.
class BookingRequest {
  final String eventType;
  final String country;
  final String state;
  final String city;
  final List<DateTime> eventDates;
  final int numberOfAdults;
  final String cateringPreference;
  final List<String> cuisines;
  final double budget;
  final String responseTime;

  BookingRequest({
    required this.eventType,
    required this.country,
    required this.state,
    required this.city,
    required this.eventDates,
    required this.numberOfAdults,
    required this.cateringPreference,
    required this.cuisines,
    required this.budget,
    required this.responseTime,
  });

  /// Converts the [BookingRequest] object into a JSON map.
  /// This map can be encoded into a JSON string and sent as the
  /// body of an HTTP POST request to the backend.
  Map<String, dynamic> toJson() {
    return {
      'eventType': eventType,
      'country': country,
      'state': state,
      'city': city,
      // Convert DateTime objects to ISO 8601 string format, which is a standard
      'eventDates': eventDates.map((date) => date.toIso8601String()).toList(),
      'numberOfAdults': numberOfAdults,
      'cateringPreference': cateringPreference,
      'cuisines': cuisines,
      'budget': budget,
      'responseTime': responseTime,
    };
  }
}

