import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String snellenFraction;
  final double diopter;

  ResultScreen({required this.snellenFraction, required this.diopter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Test Result')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your Results', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text('Snellen Fraction: $snellenFraction'),
            Text('Approximate Diopter: $diopter'),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/history');
              },
              child: Text('View History'),
            ),
          ],
        ),
      ),
    );
  }
}
