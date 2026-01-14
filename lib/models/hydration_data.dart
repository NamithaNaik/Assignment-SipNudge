
import 'package:equatable/equatable.dart';

class HydrationData extends Equatable {
  final DateTime date;
  final double amount; // in Liters
  final double goal;

  const HydrationData({
    required this.date,
    required this.amount,
    required this.goal,
  });

  @override
  List<Object?> get props => [date, amount, goal];
}
