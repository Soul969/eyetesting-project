class TestResult {
  final int? id;
  final int userId;
  final DateTime date;
  final String snellenFraction;
  final double diopter;
  final String mode; // 'full-chart' or 'single-letter'

  TestResult({
    this.id,
    required this.userId,
    required this.date,
    required this.snellenFraction,
    required this.diopter,
    required this.mode,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'snellenFraction': snellenFraction,
      'diopter': diopter,
      'mode': mode,
    };
  }

  factory TestResult.fromMap(Map<String, dynamic> map) {
    return TestResult(
      id: map['id'],
      userId: map['userId'],
      date: DateTime.parse(map['date']),
      snellenFraction: map['snellenFraction'],
      diopter: map['diopter'],
      mode: map['mode'],
    );
  }
}
