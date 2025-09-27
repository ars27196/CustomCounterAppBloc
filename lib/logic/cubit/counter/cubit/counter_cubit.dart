import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> with HydratedMixin{
  CounterCubit() : super(CounterState(counter: 0));


void updateCounter(int _counter) => emit(CounterState(counter: _counter));

  @override
  CounterState? fromJson(Map<String, dynamic> json) {
    return CounterState.fromMap(json);
  }
 
  @override
  Map<String, dynamic>? toJson(CounterState state) {
    return state.toMap();
  } 
}
