
import 'dart:math';
import '../models/hydration_data.dart';
import '../models/filter_mode.dart';

class HydrationRepository {
  final Random _random = Random();

  List<HydrationData> getDataForRange(DateTime startDate, DateTime endDate, FilterMode mode) {
    List<HydrationData> data = [];
    DateTime current = startDate;

    while (current.isBefore(endDate) || current.isAtSameMomentAs(endDate)) {
      double goal = 2.5; 
      double amount = 1.0 + _random.nextDouble() * 2.0; 
      
      if (_random.nextDouble() < 0.2) {
        amount = 0.5 + _random.nextDouble() * 1.5;
      }

      data.add(HydrationData(
        date: current,
        amount: double.parse(amount.toStringAsFixed(2)),
        goal: goal,
      ));

      if (mode == FilterMode.weekly) {
         current = current.add(const Duration(days: 1));
      } else if (mode == FilterMode.monthly) {
         current = current.add(const Duration(days: 1));
      } else {
         current = DateTime(current.year, current.month + 1, 1);
      }
    }
    return data;
  }
}
