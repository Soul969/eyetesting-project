import 'package:flutter/material.dart';

class CalibrationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calibration')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Screen Calibration', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Text('Place a credit card on the screen and adjust the rectangle to match its size. This helps calibrate the chart for accurate testing.'),
            // TODO: Add calibration widget
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/chart');
              },
              child: Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
