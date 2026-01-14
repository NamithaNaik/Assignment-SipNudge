
import 'package:equatable/equatable.dart';
import '../models/filter_mode.dart';
import '../models/hydration_data.dart';

enum ChartType { bar, area }

class AnalysisState extends Equatable {
  final FilterMode filterMode;
  final DateTime currentDate;
  final List<HydrationData> data;
  final ChartType chartType;
  final int? selectedIndex;
  final bool isLoading;

  const AnalysisState({
    this.filterMode = FilterMode.weekly,
    required this.currentDate,
    this.data = const [],
    this.chartType = ChartType.bar,
    this.selectedIndex,
    this.isLoading = false,
  });

  AnalysisState copyWith({
    FilterMode? filterMode,
    DateTime? currentDate,
    List<HydrationData>? data,
    ChartType? chartType,
    int? selectedIndex,
    bool? isLoading,
  }) {
    return AnalysisState(
      filterMode: filterMode ?? this.filterMode,
      currentDate: currentDate ?? this.currentDate,
      data: data ?? this.data,
      chartType: chartType ?? this.chartType,
      selectedIndex: selectedIndex, 
      isLoading: isLoading ?? this.isLoading,
    );
  }
  
  AnalysisState copyWithSelection(int? index) {
      return AnalysisState(
      filterMode: filterMode,
      currentDate: currentDate,
      data: data,
      chartType: chartType,
      selectedIndex: index,
      isLoading: isLoading,
    );
  }

  @override
  List<Object?> get props => [filterMode, currentDate, data, chartType, selectedIndex, isLoading];
}
