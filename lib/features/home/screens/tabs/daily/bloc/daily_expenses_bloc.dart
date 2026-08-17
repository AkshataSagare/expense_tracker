import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'daily_expenses_event.dart';
part 'daily_expenses_state.dart';

class DailyExpensesBloc extends Bloc<DailyExpensesEvent, DailyExpensesState> {
  DailyExpensesBloc() : super(DailyExpensesInitial()) {
    on<DailyExpensesEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
