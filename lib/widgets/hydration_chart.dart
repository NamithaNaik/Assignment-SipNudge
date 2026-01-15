import 'dart:ui';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../cubit/analysis_cubit.dart';
import '../cubit/analysis_state.dart';
import '../models/hydration_data.dart';
import '../models/filter_mode.dart';
import '../core/app_colors.dart';
import 'package:gap/gap.dart';

class HydrationChart extends StatelessWidget {
  const HydrationChart({super.key});

  @override
  Widget build(BuildContext context) {
    final maxY = 2.5 * 1.2; // add headroom

    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(20.w),
      height: 380.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        color: Colors.white.withOpacity(0.05),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            offset: Offset(4.w, 4.h),
            blurRadius: 4.r,
            spreadRadius: 0,
          ),
        ],
      ),
      child: BlocBuilder<AnalysisCubit, AnalysisState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
    
          return Column(
            children: [
              _buildHeader(context, state),
              Gap(20.h),
              Expanded(
                child: state.chartType == ChartType.bar
                    ? Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _buildBarChart(context, state),
    
                          if (state.selectedIndex != null)
                            _BarTooltipOverlay(
                              index: state.selectedIndex!,
                              value: state.data[state.selectedIndex!].amount,
                              maxY: maxY,
                              barCount: state.data.length,
                            ),
                        ],
                      )
                    : Stack(
      clipBehavior: Clip.none,
      children: [
    _buildAreaChart(context, state),
    
    if (state.selectedIndex != null)
      _LineTooltipOverlay(
        index: state.selectedIndex!,
        value: state.data[state.selectedIndex!].amount,
        maxY: maxY,
        pointCount: state.data.length,
      ),
      ],
    )
                // _buildAreaChart(context, state),
              ),
            ],
          );
        },
      ),
    );}

  Widget _buildHeader(BuildContext context, AnalysisState state) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Drink Completion(L)",
          style: TextStyle(
            color: AppColors.colorWhite,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        Container(
          height: 36.h,
          decoration: BoxDecoration(
            color: AppColors.colorWhite,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Row(
            children: [
              _buildChartToggleIcon(
                context,
                icon: Icons.bar_chart,
                isSelected: state.chartType == ChartType.bar,
                onTap: () {
                  if (state.chartType != ChartType.bar)
                    context.read<AnalysisCubit>().toggleChartType();
                },
              ),
              _buildChartToggleIcon(
                context,
                icon: Icons.show_chart,
                isSelected: state.chartType == ChartType.area,
                onTap: () {
                  if (state.chartType != ChartType.area)
                    context.read<AnalysisCubit>().toggleChartType();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChartToggleIcon(
    BuildContext context, {
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 32.h,
        margin: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.activeChartType : Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : AppColors.greyText,
          size: 20.sp,
        ),
      ),
    );
  }

  Widget _buildBarChart(BuildContext context, AnalysisState state) {
    // Determine max Y for scaling
    double maxY = 3.0;
    if (state.data.isNotEmpty) {
      maxY =
          state.data.map((e) => e.amount).reduce((a, b) => a > b ? a : b) * 1.2;
    }

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: maxY,
        barTouchData: BarTouchData(
          enabled: true,
          handleBuiltInTouches: false,
          touchCallback: (FlTouchEvent event, barTouchResponse) {
            if (event is FlTapUpEvent && barTouchResponse?.spot != null) {
              final index = barTouchResponse!.spot!.touchedBarGroupIndex;
              context.read<AnalysisCubit>().selectDataPoint(index);
            }
          },
        ),

        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) =>
                  _bottomTitles(value, meta, state),
              reservedSize: 30.h,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => _leftTitles(value, meta),
              interval: 0.5,
              reservedSize: 50.w,
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        gridData: FlGridData(
          show: false,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) =>
              FlLine(color: Colors.white10, strokeWidth: 1.w),
        ),
        borderData: FlBorderData(show: false),
        barGroups: state.data.asMap().entries.map((entry) {
          final index = entry.key;
          final data = entry.value;
          final isSelected = state.selectedIndex == index;

          return BarChartGroupData(
            x: index,
            showingTooltipIndicators: [],
            barRods: [
              BarChartRodData(
                toY: data.amount,
                // Highlight selected bar?
                color: isSelected
                    ? AppColors.activeBarColor
                    : AppColors.inactiveBarColor,
                width: 36.w,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(4.r),
                  topRight: Radius.circular(4.r),
                ),
                // backDrawRodData: BackgroundBarChartRodData(
                //   show: true,
                //   toY: 3.0, // Max height background
                //   //color: Colors.white.withOpacity(0.05),
                // ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAreaChart(BuildContext context, AnalysisState state) {
    double maxY = 3.0; // Fixed max for consistency

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: maxY,
        lineTouchData: LineTouchData(
          enabled: true,
          handleBuiltInTouches: false,
          touchCallback: (event, response) {
            if (event is FlTapUpEvent &&
                response?.lineBarSpots?.isNotEmpty == true) {
              final index = response!.lineBarSpots!.first.spotIndex;
              context.read<AnalysisCubit>().selectDataPoint(index);
            }
          },
        ),
        gridData: FlGridData(
          show: false,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) =>
              FlLine(color: Colors.white10, strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) =>
                  _bottomTitles(value, meta, state),
              reservedSize: 30.w,
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) => _leftTitles(value, meta),
              interval: 0.5,
              reservedSize: 50.w,
            ),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: state.data.asMap().entries.map((e) {
              return FlSpot(e.key.toDouble(), e.value.amount);
            }).toList(),
            isCurved: true,
            color: AppColors.waveColor,
            barWidth: 3.w,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) {
                return FlDotCirclePainter(
                  radius: 4.r,
                  color: Colors.white,
                  strokeWidth: 3.w,
                  strokeColor: AppColors.waveColor,
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0085FF).withOpacity(0.5),
                  Color(0xFF2D6497).withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomTitles(double value, TitleMeta meta, AnalysisState state) {
    if (value < 0 || value >= state.data.length) return const SizedBox.shrink();
    final index = value.toInt();
    final data = state.data[index];
    final date = data.date;

    String text;
    if (state.filterMode == FilterMode.weekly) {
      text = DateFormat('d').format(date); // 16, 17, 18
    } else if (state.filterMode == FilterMode.monthly) {
      // If daily data shown for month, show roughly every 5 days?
      if (date.day % 5 == 0 || date.day == 1) {
        text = DateFormat('d').format(date);
      } else {
        return const SizedBox.shrink();
      }
    } else {
      text = DateFormat('MMM').format(date);
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.tilesColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _leftTitles(double value, TitleMeta meta) {
    // value is in Liters (0 to 3.0)
    // 2.5L is 100%
    final int percentage = ((value / 2.5) * 100).toInt();
    if (percentage % 20 != 0)
      return const SizedBox.shrink(); // Show only 0, 20, 40...

    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(
        "$percentage%",
        style: TextStyle(
          color: AppColors.tilesColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(size.width / 2, size.height);
    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _BarPinTooltip extends StatelessWidget {
  final double value;
  final bool showPercentage;

  const _BarPinTooltip({required this.value, this.showPercentage = true});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60.h,
      width: 60.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // The Location Icon
          Container(
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Icon(
              Icons.location_on,
              size: 55.sp,
              color: AppColors.activeBarColor,
            ),
          ),
          // The Text inside
          Positioned(
            top: 10.h,
            child: Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.colorWhite,
              ),
              child: Text(
                showPercentage
                    ? "${((value / 2.5) * 100).toInt()}%"
                    : "${value.toStringAsFixed(2)}L",
                style: TextStyle(
                  color: AppColors.toolTipTextColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BarTooltipOverlay extends StatelessWidget {
  final int index;
  final double value;
  final double maxY;
  final int barCount;

  const _BarTooltipOverlay({
    required this.index,
    required this.value,
    required this.maxY,
    required this.barCount,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      bottom: 0,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double chartHeight = 260.h;
          final double leftAxisWidth = 40.w; // SAME as reservedSize

          final double chartWidth = constraints.maxWidth;
          final double usableWidth = chartWidth - leftAxisWidth;

          final double spacePerBar = usableWidth / barCount;

          final double centerX =
              leftAxisWidth + (spacePerBar * index) + spacePerBar / 2;

          final double barTop = chartHeight - (value / maxY * chartHeight);

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: centerX - 30.w,
                top: barTop - 40.h,
                child: _BarPinTooltip(value: value),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LineTooltipOverlay extends StatelessWidget {
  final int index;
  final double value;
  final double maxY;
  final int pointCount;

  const _LineTooltipOverlay({
    required this.index,
    required this.value,
    required this.maxY,
    required this.pointCount,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      bottom: 0,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double leftAxisWidth = 40.w;   // SAME as reservedSize
          final double bottomAxisHeight = 30.h; // SAME as reservedSize

          final chartWidth = constraints.maxWidth;
          final chartHeight = constraints.maxHeight;

          final usableWidth = chartWidth - leftAxisWidth;
          final usableHeight = chartHeight - bottomAxisHeight;

          // 🔹 exact X center of point
          final dx = leftAxisWidth +
              (usableWidth / (pointCount - 1)) * index;

          // 🔹 exact Y top of point
          final dy =
              usableHeight - (value / maxY) * usableHeight;

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: dx - 30.w, // half tooltip width
                top: dy - 65.h,  // above the point
                child: _BarPinTooltip(
                  value: value,
                  showPercentage: false, // Show Liters for Area Chart
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
