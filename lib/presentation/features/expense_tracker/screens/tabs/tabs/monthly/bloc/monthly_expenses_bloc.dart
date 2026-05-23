import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'monthly_expenses_event.dart';
part 'monthly_expenses_state.dart';

class MonthlyExpensesBloc extends Bloc<MonthlyExpensesEvent, MonthlyExpensesState> {
  MonthlyExpensesBloc() : super(MonthlyExpensesInitial()) {
    on<MonthlyExpensesEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
