import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/booking_request.dart';
import '../providers/booking_provider.dart';
import '../widgets/date_picker_widget.dart';
import '../widgets/dropdown_widget.dart';

/// A screen containing a detailed form for users to create a new event booking.
class CreateBookingScreen extends StatefulWidget {
  const CreateBookingScreen({super.key});

  @override
  _CreateBookingScreenState createState() => _CreateBookingScreenState();
}

class _CreateBookingScreenState extends State<CreateBookingScreen> {
  final _formKey = GlobalKey<FormState>();

  // Form state variables
  String? _eventType;
  String? _country;
  final _stateController = TextEditingController(text: 'Rajasthan');
  final _cityController = TextEditingController(text: 'Jaipur');
  List<DateTime> _eventDates = [];
  int _numberOfAdults = 100;
  String _cateringPreference = 'Non-veg';
  List<String> _selectedCuisines = [];
  double _budget = 50000;
  String _responseTime = '2 days';

  // Hardcoded options for multi-select chips and sliders
  final List<String> _cateringOptions = ['Veg', 'Non-veg', 'Both'];
  final List<String> _cuisineOptions = ['Indian', 'Italian', 'Asian', 'Mexican', 'Continental', 'Chinese'];
  final List<String> _responseTimeOptions = ['24 hours', '2 days', '1 week'];

  @override
  void initState() {
    super.initState();
    // Fetch dynamic data for the form (event types, countries) after the first frame is built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BookingProvider>(context, listen: false).fetchFormData();
    });
  }

  @override
  void dispose() {
    // Clean up text editing controllers to prevent memory leaks.
    _stateController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  /// Handles form validation and submission.
  Future<void> _submitForm() async {
    // First, validate the form fields.
    if (_formKey.currentState!.validate()) {
      // Then, check for custom validation, like ensuring at least one date is picked.
      if (_eventDates.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select at least one event date')),
        );
        return;
      }

      // Create a BookingRequest object with the form data.
      final bookingRequest = BookingRequest(
        eventType: _eventType!,
        country: _country!,
        state: _stateController.text,
        city: _cityController.text,
        eventDates: _eventDates,
        numberOfAdults: _numberOfAdults,
        cateringPreference: _cateringPreference,
        cuisines: _selectedCuisines,
        budget: _budget,
        responseTime: _responseTime,
      );

      // Call the provider to submit the booking.
      final success = await Provider.of<BookingProvider>(context, listen: false)
          .createBooking(bookingRequest);

      // Show a success or failure message based on the API response.
      if (mounted) {
        if (success) {
          _showSuccessDialog();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to submit booking. Please try again.')),
          );
        }
      }
    }
  }

  /// Displays a success dialog after a successful booking submission.
  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Success!'),
        content: Text('Your booking request has been submitted. You will receive offers within $_responseTime.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
              Navigator.of(context).pop(); // Go back from the form screen
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Banquet Booking')),
      body: Consumer<BookingProvider>(
        builder: (context, bookingProvider, child) {
          // Show a loading indicator while fetching initial form data.
          if (bookingProvider.eventTypes.isEmpty || bookingProvider.countries.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          // Set default values for dropdowns once the data is available.
          _eventType ??= bookingProvider.eventTypes.first;
          _country ??= bookingProvider.countries.first['name'];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('Event Details'),
                  DropdownWidget(
                    value: _eventType,
                    items: bookingProvider.eventTypes,
                    onChanged: (value) => setState(() => _eventType = value),
                    label: 'Event Type'
                  ),
                  
                  const SizedBox(height: 24),
                  _buildSectionHeader('Location'),
                  DropdownWidget(
                    value: _country,
                    items: bookingProvider.countries.map((c) => c['name'] as String).toList(),
                    onChanged: (value) => setState(() => _country = value),
                    label: 'Country'
                  ),
                  const SizedBox(height: 16),
                  _buildTextFormField('State', controller: _stateController),
                  const SizedBox(height: 16),
                  _buildTextFormField('City', controller: _cityController),
                  
                  const SizedBox(height: 24),
                  _buildSectionHeader('Event Dates'),
                  DatePickerWidget(
                    dates: _eventDates,
                    onDateAdded: (date) => setState(() => _eventDates.add(date)),
                    onDateRemoved: (index) => setState(() => _eventDates.removeAt(index)),
                  ),
                  
                  const SizedBox(height: 24),
                  _buildSectionHeader('Guest & Catering'),
                   Text('Number of Adults: $_numberOfAdults'),
                  Slider(
                    value: _numberOfAdults.toDouble(),
                    min: 10,
                    max: 1000,
                    divisions: 99,
                    label: _numberOfAdults.round().toString(),
                    onChanged: (double value) {
                      setState(() {
                        _numberOfAdults = value.round();
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  Text('Catering Preference', style: Theme.of(context).textTheme.titleMedium),
                  Wrap(
                    spacing: 8.0,
                    children: _cateringOptions.map((option) => ChoiceChip(
                      label: Text(option),
                      selected: _cateringPreference == option,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() => _cateringPreference = option);
                        }
                      },
                    )).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Preferred Cuisines', style: Theme.of(context).textTheme.titleMedium),
                  Wrap(
                    spacing: 8.0,
                    children: _cuisineOptions.map((cuisine) => FilterChip(
                      label: Text(cuisine),
                      selected: _selectedCuisines.contains(cuisine),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedCuisines.add(cuisine);
                          } else {
                            _selectedCuisines.remove(cuisine);
                          }
                        });
                      },
                    )).toList(),
                  ),
                  
                  const SizedBox(height: 24),
                  _buildSectionHeader('Budget & Response'),
                  Text('Budget (INR): ${_budget.toStringAsFixed(0)}'),
                   Slider(
                    value: _budget,
                    min: 10000,
                    max: 500000,
                    divisions: 49,
                    label: '₹${_budget.toStringAsFixed(0)}',
                    onChanged: (value) {
                      setState(() {
                        _budget = value;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownWidget(
                    value: _responseTime,
                    items: _responseTimeOptions,
                    onChanged: (value) => setState(() => _responseTime = value!),
                    label: 'Get Offers Within',
                  ),

                  const SizedBox(height: 30),
                  Center(
                    child: bookingProvider.isLoading
                        ? const CircularProgressIndicator()
                        : ElevatedButton(
                            onPressed: _submitForm,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                              textStyle: const TextStyle(fontSize: 18)
                            ),
                            child: const Text('Submit Request'),
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Helper Widgets for building form elements to keep the code clean.
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
    );
  }
  
   Widget _buildTextFormField(String label, {required TextEditingController controller}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) => value == null || value.isEmpty ? 'Please enter $label' : null,
    );
  }
}





