import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../controller/dashboard_controller.dart';

class ActiveUserCharts extends StatefulWidget {
  const ActiveUserCharts({super.key});

  @override
  State<ActiveUserCharts> createState() => _ActiveUserChartsState();
}

class _ActiveUserChartsState extends State<ActiveUserCharts> {
  List<_SplineAreaData>? chartData;
  TooltipBehavior? _tooltipBehavior;
  var controller = Get.find<DashboardController>();

  @override
  void initState() {
    _tooltipBehavior = TooltipBehavior(enable: true);
    chartData = controller.chartUserData
        .map((data) => _SplineAreaData(data.x, data.y))
        .toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildSplineAreaChart();
  }

  SfCartesianChart _buildSplineAreaChart() {
    return SfCartesianChart(
      legend: const Legend(isVisible: true, opacity: 0.7),
      title: const ChartTitle(),
      plotAreaBorderWidth: 0,
      primaryXAxis: const CategoryAxis(
        majorGridLines: MajorGridLines(width: 0),
        edgeLabelPlacement: EdgeLabelPlacement.shift,
        axisLine: AxisLine(width: 0),
        majorTickLines: MajorTickLines(width: 0),
        labelPlacement: LabelPlacement.onTicks,
      ),
      primaryYAxis: NumericAxis(
        minimum: 0,
        maximum: controller.heighestUserTotal.toDouble() + 2,
        axisLine: AxisLine(width: 0),
        majorGridLines: MajorGridLines(width: 0.4),
      ),
      series: _buildSplineAreaSeries(),
      tooltipBehavior: _tooltipBehavior,
    );
  }

  List<CartesianSeries<_SplineAreaData, String>> _buildSplineAreaSeries() {
    return <CartesianSeries<_SplineAreaData, String>>[
      SplineAreaSeries<_SplineAreaData, String>(
        dataSource: chartData,
        xValueMapper: (_SplineAreaData data, int index) => data.day,
        yValueMapper: (_SplineAreaData data, int index) => data.y1,
        color: Color(0xFFE6EEF5),
        isVisibleInLegend: false,
      ),
    ];
  }

  @override
  void dispose() {
    chartData!.clear();
    super.dispose();
  }
}

class _SplineAreaData {
  _SplineAreaData(this.day, this.y1);
  final String day;
  final double y1;
}
