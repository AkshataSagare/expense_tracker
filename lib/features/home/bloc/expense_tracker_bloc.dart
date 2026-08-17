import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'expense_tracker_event.dart';
part 'expense_tracker_state.dart';

class ExpenseTrackerBloc extends Bloc<ExpenseTrackerEvent, ExpenseTrackerState> {
  ExpenseTrackerBloc() : super(ExpenseTrackerInitial()) {
    on<ExpenseTrackerEvent>((event, emit) {

    });
  }
}
