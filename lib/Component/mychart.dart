import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MyChart extends StatelessWidget {
  final List<Map<String, dynamic>> expenseData;

  const MyChart({super.key, required this.expenseData});

  // Function to get total expense per weekday
  Map<String, double> getWeeklyData() {
    Map<String, double> weeklyTotals = {
      'S': 0.0,
      'M': 0.0,
      'T': 0.0,
      'W': 0.0,
      'T2': 0.0,
      'F': 0.0,
      'S2': 0.0,
    };

    for (var item in expenseData) {
      double amount = double.tryParse(item['amount'].toString()) ?? 0.0;
      DateTime now = DateTime.now();
      int weekday = now.weekday; // 1 = Monday, 7 = Sunday

      switch (weekday) {
        case 1:
          weeklyTotals['M'] = weeklyTotals['M']! + amount;
          break;
        case 2:
          weeklyTotals['T'] = weeklyTotals['T']! + amount;
          break;
        case 3:
          weeklyTotals['W'] = weeklyTotals['W']! + amount;
          break;
        case 4:
          weeklyTotals['T2'] = weeklyTotals['T2']! + amount;
          break;
        case 5:
          weeklyTotals['F'] = weeklyTotals['F']! + amount;
          break;
        case 6:
          weeklyTotals['S2'] = weeklyTotals['S2']! + amount;
          break;
        case 7:
          weeklyTotals['S'] = weeklyTotals['S']! + amount;
          break;
      }
    }
    return weeklyTotals;
  }

  @override
  Widget build(BuildContext context) {
    final weeklyTotals = getWeeklyData();

    final days = ['S', 'M', 'T', 'W', 'T2', 'F', 'S2'];

    final barGroups = List.generate(days.length, (index) {
      final day = days[index];
      final value = weeklyTotals[day] ?? 0.0;

      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: value,
            width: 18,
            borderRadius: BorderRadius.circular(4),
            color: value > 0 ? Color(0xFF00E676) : Colors.grey[300],
            backDrawRodData: BackgroundBarChartRodData(
              show: true,
              toY: weeklyTotals.values.reduce((a, b) => a > b ? a : b) + 10,
              color: Colors.grey[300],
            ),
          ),
        ],
      );
    });

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: AspectRatio(
        aspectRatio: 1.8,
        child: BarChart(
          BarChartData(
            maxY: weeklyTotals.values.reduce((a, b) => a > b ? a : b) + 10,
            barGroups: barGroups,
            gridData: const FlGridData(show: false),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              leftTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 24,
                  getTitlesWidget: (value, meta) {
                    final label = days[value.toInt()];
                    return Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        label == 'T2' ? 'T' : (label == 'S2' ? 'S' : label),
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
