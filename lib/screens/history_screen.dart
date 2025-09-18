import 'package:flutter/material.dart';
import '../models/test_result.dart';

class HistoryScreen extends StatelessWidget {
  final List<TestResult> results;

  HistoryScreen({required this.results});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('History')),
      body: ListView.builder(
        itemCount: results.length,
        itemBuilder: (context, index) {
          final result = results[index];
          return ListTile(
            title: Text('Date: ${result.date.toLocal().toString().split(' ')[0]}'),
            subtitle: Text('Snellen: ${result.snellenFraction}, Diopter: ${result.diopter}, Mode: ${result.mode}'),
          );
        },
      ),
    );
  }
}
