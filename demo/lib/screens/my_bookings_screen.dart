import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/booking.dart';
import '../widgets/booking_card.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  _MyBookingsScreenState createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  late Future<List<Booking>> _bookingsFuture;

  @override
  void initState() {
    super.initState();
    // Fetch the bookings when the screen is first initialized.
    _bookingsFuture = _fetchBookings();
  }

  /// Fetches the list of bookings from the backend using the ApiService.
  Future<List<Booking>> _fetchBookings() async {
    try {
      // The ApiService automatically sends the required authentication token.
      final response = await ApiService.get('bookings');
      final List<dynamic> bookingData = response['data'];
      // Parse the JSON data into a list of Booking objects.
      return bookingData.map((data) => Booking.fromJson(data)).toList();
    } catch (e) {
      // If an error occurs, print it and rethrow an exception to be caught by the FutureBuilder.
      print(e);
      throw Exception('Failed to load bookings. Please try again.');
    }
  }

  /// A handler for the RefreshIndicator to re-fetch bookings.
  Future<void> _onRefresh() async {
    setState(() {
      _bookingsFuture = _fetchBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bookings'),
      ),
      body: FutureBuilder<List<Booking>>(
        future: _bookingsFuture,
        builder: (context, snapshot) {
          // Show a loading spinner while the data is being fetched.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // Show an error message if the future completed with an error.
          else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Error: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            );
          }
          // Show a message if there is no data or the data list is empty.
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'You have no bookings yet.',
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
            );
          }
          // If data is successfully fetched, display the list of bookings.
          else {
            final bookings = snapshot.data!;
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView.builder(
                padding: const EdgeInsets.all(8.0),
                itemCount: bookings.length,
                itemBuilder: (ctx, i) => BookingCard(booking: bookings[i]),
              ),
            );
          }
        },
      ),
    );
  }
}


