class DailyHealthData {
  const DailyHealthData({
    required this.day,
    required this.steps,
    required this.sleepHours,
    required this.averageHeartRate,
    required this.restingHeartRate,
    required this.sampleCount,
    this.sourceCounts = const {},
  });

  final DateTime day;
  final int steps;
  final double sleepHours;
  final double averageHeartRate;
  final double restingHeartRate;
  final int sampleCount;
  final Map<String, int> sourceCounts;

  static DailyHealthData empty(DateTime day) {
    return DailyHealthData(
      day: DateTime(day.year, day.month, day.day),
      steps: 0,
      sleepHours: 0,
      averageHeartRate: 0,
      restingHeartRate: 0,
      sampleCount: 0,
    );
  }
}
