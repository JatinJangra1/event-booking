import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// A widget that allows users to select multiple dates and displays them as chips.
class DatePickerWidget extends StatefulWidget {
  final List<DateTime> dates;
  final Function(DateTime) onDateAdded;
  final Function(int) onDateRemoved;

  const DatePickerWidget({
    super.key,
    required this.dates,
    required this.onDateAdded,
    required this.onDateRemoved,
  });

  @override
  _DatePickerWidgetState createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  /// Opens the native date picker dialog to select a new date.
  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      // Set an initial date that's reasonably in the future.
      initialDate: DateTime.now().add(const Duration(days: 30)),
      // Set the earliest selectable date to today.
      firstDate: DateTime.now(),
      // Set a reasonable limit for the latest selectable date.
      lastDate: DateTime(2026),
    );

    // If a date was successfully picked, call the callback function.
    if (picked != null) {
      widget.onDateAdded(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Button to trigger the date picker dialog.
        ElevatedButton.icon(
          onPressed: _selectDate,
          icon: const Icon(Icons.calendar_today, size: 20),
          label: const Text('Add Event Date'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Display the list of selected dates only if it's not empty.
        if (widget.dates.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.dates.asMap().entries.map((entry) {
              final index = entry.key;
              final date = entry.value;
              // Use a Chip widget to display each date.
              return Chip(
                label: Text(DateFormat('dd MMM yyyy').format(date)),
                labelStyle: TextStyle(
                  color: Theme.of(context).primaryColorDark,
                  fontWeight: FontWeight.w500,
                ),
                backgroundColor:
                    Theme.of(context).primaryColor.withOpacity(0.1),
                deleteIcon: const Icon(Icons.close, size: 18),
                onDeleted: () => widget.onDateRemoved(index),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(
                    color: Theme.of(context).primaryColor.withOpacity(0.2),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}

