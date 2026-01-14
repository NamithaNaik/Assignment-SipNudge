
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/hydration_repository.dart';
import '../models/filter_mode.dart';
import 'analysis_state.dart';

class AnalysisCubit extends Cubit<AnalysisState> {
  final HydrationRepository _repository;

  AnalysisCubit(this._repository)
      : super(AnalysisState(currentDate: DateTime.now())) {
    loadData();
  }

  void loadData() {
    emit(state.copyWith(isLoading: true));
    final range = _calculateDateRange(state.currentDate, state.filterMode);
    final data = _repository.getDataForRange(range.start, range.end, state.filterMode);
    emit(state.copyWith(data: data, isLoading: false));
  }

  void changeFilter(FilterMode mode) {
    emit(state.copyWith(filterMode: mode, currentDate: DateTime.now()));
    loadData();
  }

  void toggleChartType() {
    final newType = state.chartType == ChartType.bar ? ChartType.area : ChartType.bar;
    emit(state.copyWith(chartType: newType));
  }

  void nextPeriod() {
    final newDate = _moveDate(state.currentDate, state.filterMode, 1);
    emit(state.copyWith(currentDate: newDate));
    loadData();
  }

  void previousPeriod() {
    final newDate = _moveDate(state.currentDate, state.filterMode, -1);
    emit(state.copyWith(currentDate: newDate));
    loadData();
  }

  void selectDataPoint(int? index) {
    emit(state.copyWithSelection(index));
  }

  DateTime _moveDate(DateTime date, FilterMode mode, int direction) {
    switch (mode) {
      case FilterMode.weekly:
        return date.add(Duration(days: 7 * direction));
      case FilterMode.monthly:
        return DateTime(date.year, date.month + direction, date.day);
      case FilterMode.yearly:
        return DateTime(date.year + direction, date.month, date.day);
    }
  }

  ({DateTime start, DateTime end}) _calculateDateRange(DateTime date, FilterMode mode) {
     switch (mode) {
      case FilterMode.weekly:
        int daysToSubtract = date.weekday - 1; 
        final start = date.subtract(Duration(days: daysToSubtract));
        final end = start.add(const Duration(days: 6));
        return (start: start, end: end);
      case FilterMode.monthly:
         final start = DateTime(date.year, date.month, 1);
         final nextMonth = DateTime(date.year, date.month + 1, 1);
         final end = nextMonth.subtract(const Duration(days: 1));
         return (start: start, end: end);
      case FilterMode.yearly:
         final start = DateTime(date.year, 1, 1);
         final end = DateTime(date.year, 12, 31);
         return (start: start, end: end);
     }
  }
}
