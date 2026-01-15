
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../core/app_colors.dart';

class HydrationSourceCard extends StatelessWidget {
  const HydrationSourceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.hydrationSourceCard,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            offset: Offset(4.w, 4.h),
            blurRadius: 4.r,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hydration Source",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Gap(20.h),
          Row(
            children: [
              SizedBox(
                height: 120.h,
                width: 120.w,
                child: Stack(
                  children: [
                    PieChart(
                      PieChartData(
                        sectionsSpace: 0,
                        centerSpaceRadius: 40.r,
                        startDegreeOffset: 180,
                        sections: [
                          PieChartSectionData(
                            gradient: AppColors.water,
                            value: 80,
                            title: '',
                            radius: 12.r,
                          ),
                          PieChartSectionData(
                            gradient: AppColors.foodGreen,
                            value: 20,
                            title: '',
                            radius: 12.r,
                          ),
                          PieChartSectionData(
                            color: Colors.transparent,
                            value: 0, 
                            title: '',
                            radius: 12.r,
                          ),
                        ],
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "100%",
                             style: TextStyle(
                              color: Colors.white,
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Water Intake",
                             style: TextStyle(
                              color: AppColors.colorWhite,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w400
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Gap(20.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLegendItem(AppColors.water, "Water (80%)"),
                  Gap(8.h),
                  _buildLegendItem(AppColors.foodGreen, "Food (20%)"),
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildLegendItem(LinearGradient color, String text) {
    return Row(
      children: [
        Container(
          width: 12.w,
          height: 12.h,
          decoration: BoxDecoration(
            gradient: color,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        Gap(8.w),
        Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 16.sp,fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
