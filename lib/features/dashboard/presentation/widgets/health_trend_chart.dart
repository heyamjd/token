import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../health_sync/domain/entities/daily_health_data.dart';

class HealthTrendChart extends StatelessWidget {
  const HealthTrendChart({required this.data, super.key});

  final List<DailyHealthData> data;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text('Not enough records to draw trend lines yet.'),
        ),
      );
    }

    final sorted = data.toList()..sort((a, b) => a.day.compareTo(b.day));
    final maxSteps = max(1, sorted.map((e) => e.steps).reduce(max));

    final stepSpots = <FlSpot>[];
    final heartSpots = <FlSpot>[];

    for (var i = 0; i < sorted.length; i++) {
      final record = sorted[i];
      stepSpots.add(FlSpot(i.toDouble(), (record.steps / maxSteps) * 100));
      heartSpots.add(
        FlSpot(i.toDouble(), record.averageHeartRate.clamp(0, 120)),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Health Trends (7 Days)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            const Text('Teal: Steps (normalized)  |  Orange: Avg heart rate'),
            const SizedBox(height: 14),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: (sorted.length - 1).toDouble(),
                  minY: 0,
                  maxY: 120,
                  lineTouchData: const LineTouchData(enabled: true),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 20,
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= sorted.length) {
                            return const SizedBox.shrink();
                          }
                          final label = DateFormat(
                            'E',
                          ).format(sorted[index].day);
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              label,
                              style: const TextStyle(fontSize: 11),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 38,
                        interval: 20,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border.all(color: Colors.black12),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: stepSpots,
                      isCurved: true,
                      color: const Color(0xFF0F766E),
                      barWidth: 3,
                      dotData: const FlDotData(show: false),
                    ),
                    LineChartBarData(
                      spots: heartSpots,
                      isCurved: true,
                      color: const Color(0xFFEA580C),
                      barWidth: 3,
                      dotData: const FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
