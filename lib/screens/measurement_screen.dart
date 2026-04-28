import 'package:flutter/material.dart';
import '../models/measurement.dart';
import '../services/database_helper.dart';

class MeasurementScreen extends StatefulWidget {
  const MeasurementScreen({super.key});

  @override
  State<MeasurementScreen> createState() => _MeasurementScreenState();
}

class _MeasurementScreenState extends State<MeasurementScreen> {
  String _selectedTag = 'Rest';
  final List<String> _tags = ['Rest', 'Workout', 'Sleep', 'Stress', 'Custom'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Measurement'),
        backgroundColor: Colors.redAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.favorite, size: 100, color: Colors.red),
            const SizedBox(height: 20),
            const Text(
              'Measuring...',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            const Text('Select Tag:'),
            DropdownButton<String>(
              value: _selectedTag,
              items: _tags.map((String tag) {
                return DropdownMenuItem<String>(
                  value: tag,
                  child: Text(tag),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() => _selectedTag = newValue);
                }
              },
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              onPressed: () async {
                // Mocking measurement data as requested
                final mockMeasurement = Measurement(
                  dateTime: DateTime.now(),
                  bpm: 120, // Mocked BPM
                  tag: _selectedTag,
                );

                await DatabaseHelper().insertMeasurement(mockMeasurement);

                if (mounted) {
                  Navigator.pop(context, true); // Return to home and trigger refresh
                }
              },
              child: const Text('DONE', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
