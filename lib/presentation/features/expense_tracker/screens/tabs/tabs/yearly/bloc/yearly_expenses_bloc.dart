import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'yearly_expenses_event.dart';
part 'yearly_expenses_state.dart';

class YearlyExpensesBloc extends Bloc<YearlyExpensesEvent, YearlyExpensesState> {
  YearlyExpensesBloc() : super(YearlyExpensesInitial()) {
    on<YearlyExpensesEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
