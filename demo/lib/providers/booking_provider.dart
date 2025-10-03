import 'package:flutter/material.dart';
import '../models/booking_request.dart';
import '../services/api_service.dart';

/// Manages the state and logic related to creating and fetching bookings.
///
/// This provider handles fetching data needed for the booking form (e.g., event types)
/// and submitting the new booking request to the backend.
class BookingProvider with ChangeNotifier {
  bool _isLoading = false;
  /// `true` when a network request is in progress.
  bool get isLoading => _isLoading;

  List<String> _eventTypes = [];
  /// A list of available event types fetched from the backend.
  List<String> get eventTypes => _eventTypes;

  List<Map<String, dynamic>> _countries = [];
  /// A list of available countries fetched from the backend.
  List<Map<String, dynamic>> get countries => _countries;

  /// Fetches the initial data required for the booking form, such as
  /// event types and countries, from the backend.
  Future<void> fetchFormData() async {
    try {
      final eventTypeResponse = await ApiService.get('eventTypes');
      if (eventTypeResponse['data'] != null) {
        // Ensure the data is correctly cast to a list of strings
        _eventTypes = List<String>.from(eventTypeResponse['data']);
      }

      final countryResponse = await ApiService.get('countries');
      if (countryResponse['data'] != null) {
        // Ensure the data is correctly cast to a list of maps
        _countries = List<Map<String, dynamic>>.from(countryResponse['data']);
      }
      
      notifyListeners();
    } catch (e) {
      print("Error fetching form data: $e");
      // In a real app, you would want to handle this error more gracefully
    }
  }

  /// Submits a new booking request to the backend.
  ///
  /// [bookingRequest] The booking details to be submitted.
  /// Returns `true` on success, `false` otherwise.
  Future<bool> createBooking(BookingRequest bookingRequest) async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final response = await ApiService.post('bookings', bookingRequest.toJson());
      _isLoading = false;
      notifyListeners();
      
      // The backend response includes a 'success' key, which we check here.
      return response.containsKey('success') && response['success'] == true;
    } catch (e) {
      print("Error creating booking: $e");
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}

