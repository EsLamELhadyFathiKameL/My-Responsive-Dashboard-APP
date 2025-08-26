import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MyCustomIncomeChart extends StatefulWidget {
  const MyCustomIncomeChart({super.key});

  @override
  State<MyCustomIncomeChart> createState() => _MyCustomIncomeChartState();
}

class _MyCustomIncomeChartState extends State<MyCustomIncomeChart> {
  int activeIndex = -1;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3,
      child: PieChart(myCustomGetChartDataMethod()),
    );
  }

  PieChartData myCustomGetChartDataMethod() {
    return PieChartData(
      sectionsSpace: 0,
      pieTouchData: PieTouchData(
        enabled: true,
        touchCallback: (FlTouchEvent event, pieTouchResponse) {
          activeIndex =
              pieTouchResponse?.touchedSection?.touchedSectionIndex ?? -1;
          setState(() {});
        },
      ),
      sections: [
        PieChartSectionData(
          showTitle: false,
          radius: activeIndex == 0 ? 35 : 30,
          value: 40,
          color: const Color(0xff208CC8),
        ),
        PieChartSectionData(
          showTitle: false,
          radius: activeIndex == 1 ? 35 : 30,
          value: 25,
          color: const Color(0xff4EB7F2),
        ),
        PieChartSectionData(
          showTitle: false,
          radius: activeIndex == 2 ? 35 : 30,
          value: 20,
          color: const Color(0xff064061),
        ),
        PieChartSectionData(
          showTitle: false,
          radius: activeIndex == 3 ? 35 : 30,
          value: 22,
          color: const Color(0xffE2DECD),
        ),
      ],
    );
  }
}
