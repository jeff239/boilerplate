import 'package:hydrated_bloc/hydrated_bloc.dart';

/// Module 6: HydratedCubit (persistence)
/// -------------------------------------
/// Objectif: persister l'état localement (sur disque) pour le retrouver après
/// un redémarrage de l'app. HydratedBloc/HydratedCubit sérialisent l'état en
/// JSON via toJson/fromJson.
class HydratedCounterCubit extends HydratedCubit<int> {
  HydratedCounterCubit() : super(0);

  void increment() => emit(state + 1);
  void decrement() => emit(state - 1);
  void reset() => emit(0);

  // Convertit l'état (int) -> JSON sérialisable
  @override
  Map<String, dynamic>? toJson(int state) => {'value': state};

  // Reconstruit l'état depuis le JSON
  @override
  int? fromJson(Map<String, dynamic> json) => json['value'] as int?;
}
