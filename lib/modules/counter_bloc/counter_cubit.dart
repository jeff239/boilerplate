import 'package:bloc/bloc.dart';

/// Module 1: Counter with Cubit (the simplest BLoC flavor)
/// -------------------------------------------------------
/// What you'll learn here:
/// - What a Cubit is (a lightweight BLoC)
/// - How to expose immutable state (an int here) and methods to mutate it
/// - How the UI listens to state changes via BlocBuilder
///
/// Key ideas:
/// - A Cubit holds a single stream of states. You call methods like `increment()`
///   which internally call `emit(newState)`.
/// - State should be treated as immutable: never modify it directly, always
///   create and emit a new value.
class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0);

  void increment() => emit(state + 1);
  void decrement() => emit(state - 1);
  void reset() => emit(0);
}
