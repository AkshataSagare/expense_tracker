import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'expense_tracker_event.dart';
part 'expense_tracker_state.dart';

class ExpenseTrackerBloc extends Bloc<ExpenseTrackerEvent, ExpenseTrackerState> {
  ExpenseTrackerBloc() : super(ExpenseTrackerInitial()) {
    on<ExpenseTrackerEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
