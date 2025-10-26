import 'package:bloc/bloc.dart';

import 'quote_repository.dart';

/// Un Cubit qui consomme un repository pour charger une citation.
/// Démonstration d'injection via RepositoryProvider.
sealed class QuoteState {
  const QuoteState();
}

class QuoteInitial extends QuoteState {
  const QuoteInitial();
}

class QuoteLoading extends QuoteState {
  const QuoteLoading();
}

class QuoteLoaded extends QuoteState {
  final String quote;
  const QuoteLoaded(this.quote);
}

class QuoteError extends QuoteState {
  final Object error;
  const QuoteError(this.error);
}

class QuoteCubit extends Cubit<QuoteState> {
  final QuoteRepository repo;
  QuoteCubit(this.repo) : super(const QuoteInitial());

  Future<void> load() async {
    emit(const QuoteLoading());
    try {
      final q = await repo.fetchRandomQuote();
      emit(QuoteLoaded(q));
    } catch (e) {
      emit(QuoteError(e));
    }
  }
}
