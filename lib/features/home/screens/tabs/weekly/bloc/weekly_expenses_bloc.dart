import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'weekly_expenses_event.dart';
part 'weekly_expenses_state.dart';

class WeeklyExpensesBloc extends Bloc<WeeklyExpensesEvent, WeeklyExpensesState> {
  WeeklyExpensesBloc() : super(WeeklyExpensesInitial()) {
    on<WeeklyExpensesEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
