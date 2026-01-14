
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../cubit/analysis_cubit.dart';
import '../cubit/analysis_state.dart';
import '../models/filter_mode.dart';
import '../core/app_colors.dart';
import 'package:gap/gap.dart';

class DateNavigator extends StatelessWidget {
  const DateNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalysisCubit, AnalysisState>(
      builder: (context, state) {
        final canGoNext = _canGoNext(state.currentDate, state.filterMode);
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                iconSize: 30.sp, // Increased size slightly for touch target
                icon: Icon(Icons.chevron_left, color: AppColors.colorWhite,),
                onPressed: () => context.read<AnalysisCubit>().previousPeriod(),
              ),
              Text(
                _formatDateRange(state.currentDate, state.filterMode),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                iconSize: 30.sp,
                icon: Icon(
                  Icons.chevron_right, 
                  color: canGoNext ? AppColors.colorWhite : AppColors.disabledIcon
                ),
                onPressed: canGoNext 
                    ? () => context.read<AnalysisCubit>().nextPeriod()
                    : null,
              ),
            ],
          ),
        );
      },
    );
  }

  bool _canGoNext(DateTime date, FilterMode mode) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    switch (mode) {
      case FilterMode.weekly:
        int daysToSubtract = date.weekday - 1; 
        final start = date.subtract(Duration(days: daysToSubtract));
        final end = start.add(const Duration(days: 6));
        final endDay = DateTime(end.year, end.month, end.day);
        return endDay.isBefore(today);
        
      case FilterMode.monthly:
        if (date.year < today.year) return true;
        if (date.year == today.year && date.month < today.month) return true;
        return false;
        
      case FilterMode.yearly:
        return date.year < today.year;
    }
  }

  String _formatDateRange(DateTime date, FilterMode mode) {
    // Dec 16 - Dec 22, 2024
    if (mode == FilterMode.weekly) {
       int daysToSubtract = date.weekday - 1; 
       final start = date.subtract(Duration(days: daysToSubtract));
       final end = start.add(const Duration(days: 6));
       final dateFormat = DateFormat('MMM d');
       return "${dateFormat.format(start)} - ${dateFormat.format(end)}, ${end.year}";
    } else if (mode == FilterMode.monthly) {
      return DateFormat('MMMM yyyy').format(date);
    } else {
      return DateFormat('yyyy').format(date);
    }
  }
}
