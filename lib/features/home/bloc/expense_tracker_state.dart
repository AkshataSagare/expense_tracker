part of 'expense_tracker_bloc.dart';

@immutable
sealed class ExpenseTrackerState {}

final class ExpenseTrackerInitial extends ExpenseTrackerState {}

final class ExpenseTrackerLoading extends ExpenseTrackerState {}

final class ExpenseTrackerLoaded extends ExpenseTrackerState {
  final double totalDailyExpenses;
  final double totalWeeklyExpenses;
  final double totalMonthlyExpenses;
  final double totalYearlyExpenses;

  ExpenseTrackerLoaded({
    required this.totalDailyExpenses,
    required this.totalWeeklyExpenses,
    required this.totalMonthlyExpenses,
    required this.totalYearlyExpenses,
  });
}

final class ExpenseTrackerError extends ExpenseTrackerState {
  final String message;

  ExpenseTrackerError({required this.message});
}
