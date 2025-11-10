import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/core/app_color.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../controller/dashboard_controller.dart';

class RatingChart extends StatefulWidget {
  const RatingChart({super.key});

  @override
  State<RatingChart> createState() => _RatingChartState();
}

class _RatingChartState extends State<RatingChart> {
  TooltipBehavior? _tooltipBehavior;
  final controller = Get.find<DashboardController>();

  @override
  void initState() {
    _tooltipBehavior = TooltipBehavior(
      enable: true,
      canShowMarker: false,
      format: 'point.x : point.y',
      header: '',
    );
    // _chartData = <ChartModel>[
    //   ChartModel(x: 'Sun', y: 40),
    //   ChartModel(x: 'Mon', y: 100),
    //   ChartModel(x: 'Tue', y: 200),
    //   ChartModel(x: 'Wed', y: 80),
    //   ChartModel(x: 'Thu', y: 60),
    //   ChartModel(x: 'Fri', y: 70),
    //   ChartModel(x: 'Sat', y: 30),
    // ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _buildCartesianChart();
  }

  /// Return the Cartesian Chart with Column series.
  SfCartesianChart _buildCartesianChart() {
    return SfCartesianChart(
      plotAreaBorderWidth: 0,

      title: ChartTitle(text: ''),
      primaryXAxis: CategoryAxis(
        labelStyle: TextStyle(color: Colors.grey),
        axisLine: const AxisLine(width: 0),
        labelPosition: ChartDataLabelPosition.outside,
        majorTickLines: const MajorTickLines(width: 0),
        majorGridLines: const MajorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        isVisible: true,
        minimum: 0,
        maximum: controller.heighestTotal.toDouble() + 10,
        axisLine: AxisLine(width: 0),
        majorTickLines: MajorTickLines(width: 0.3),
        majorGridLines: MajorGridLines(width: 0.4),
      ),
      series: _buildColumnSeries(),
      tooltipBehavior: _tooltipBehavior,
    );
  }

  /// Returns the list of Cartesian Column series.
  List<ColumnSeries<ChartModel, String>> _buildColumnSeries() {
    return <ColumnSeries<ChartModel, String>>[
      ColumnSeries<ChartModel, String>(
        dataSource: controller.chartData,
        xValueMapper: (ChartModel sales, int index) => sales.x,
        yValueMapper: (ChartModel sales, int index) => sales.y,
        color: AppColors.kPrimaryColor.withValues(alpha: 0.3),
        selectionBehavior: SelectionBehavior(
          enable: true,
          selectedColor: AppColors.kPrimaryColor,
          unselectedColor: AppColors.kPrimaryColor.withValues(alpha: 0.3),
          unselectedOpacity: 0.3,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(6),
          topRight: Radius.circular(6),
        ),
        width: 0.6,
        dataLabelSettings: const DataLabelSettings(
          isVisible: false,
          labelAlignment: ChartDataLabelAlignment.top,
        ),
      ),
    ];
  }

  @override
  void dispose() {
    super.dispose();
    // _chartData!.clear();
  }
}

class ChartModel {
  final String x;
  final double y;
  const ChartModel({required this.x, required this.y});
}
