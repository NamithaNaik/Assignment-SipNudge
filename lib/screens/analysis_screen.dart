
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../cubit/analysis_cubit.dart';
import '../data/hydration_repository.dart';
import '../widgets/filter_interval_selector.dart';
import '../widgets/date_navigator.dart';
import '../widgets/hydration_chart.dart';
import '../widgets/hydration_source_card.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../core/app_colors.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AnalysisCubit(HydrationRepository()),
      child: const AnalysisView(),
    );
  }
}

class AnalysisView extends StatelessWidget {
  const AnalysisView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container( // ⭐ Root gradient
      decoration: BoxDecoration(
        gradient: AppColors.background,
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,

        body: SafeArea(
            bottom: false,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(17.w),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    border: Border.all(
                      color: AppColors.bordercolor,
                      width: 1.w,
                    ),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Gap(6.h),
                      const FilterIntervalSelector(),
                      const DateNavigator(),
                    ],
                  ),
                ),
              ),
          
              Gap(10.h),
          
              Expanded(
                child: ListView(
                  padding: EdgeInsets.only(bottom: 140.h),
                  children: const [
                    HydrationChart(),
                    HydrationSourceCard(),
                  ],
                ),
              ),
            ],
          ),
        ),

        bottomNavigationBar: const CustomBottomNavBar(),
      ),
    );
  }
}




