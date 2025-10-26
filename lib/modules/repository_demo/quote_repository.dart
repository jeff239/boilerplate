import 'dart:async';

/// Un repository très simple. Dans un vrai projet, il ferait des appels HTTP/DB.
/// Ici on simule un délai réseau et on renvoie une citation aléatoire.
class QuoteRepository {
  final _quotes = <String>[
    'La simplicité est la sophistication suprême. — Léonard de Vinci',
    'Le code est comme l’humour. Quand il faut l’expliquer, c’est mauvais. — Cory House',
    'La qualité n’est pas un acte, c’est une habitude. — Aristote',
  ];

  Future<String> fetchRandomQuote() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    _quotes.shuffle();
    return _quotes.first;
  }
}
