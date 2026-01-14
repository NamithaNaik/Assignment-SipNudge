
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cubit/analysis_cubit.dart';
import '../cubit/analysis_state.dart';
import '../models/filter_mode.dart';
import '../core/app_colors.dart';

class FilterIntervalSelector extends StatelessWidget {
  const FilterIntervalSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42.h,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.colorWhite,
        borderRadius: BorderRadius.circular(25.r),
      ),
      child: BlocBuilder<AnalysisCubit, AnalysisState>(
        builder: (context, state) {
          return Row(
            children: [
              _buildTab(context, FilterMode.weekly, "Weekly", state.filterMode),
              _buildTab(context, FilterMode.monthly, "Monthly", state.filterMode),
              _buildTab(context, FilterMode.yearly, "Yearly", state.filterMode),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTab(BuildContext context, FilterMode mode, String label, FilterMode currentMode) {
    final isSelected = mode == currentMode;
    return Expanded(
      child: GestureDetector(
        onTap: () => context.read<AnalysisCubit>().changeFilter(mode),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.statusSelected : Colors.transparent,
            borderRadius: BorderRadius.circular(20.r),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16.sp,
              color: isSelected ? Colors.white : AppColors.unselectedStatus,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
