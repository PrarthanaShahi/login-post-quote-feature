import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/features/quotes/domain/quote_model.dart';
import 'package:internshipproject/features/quotes/presentation/providers/quote_dependency_provider.dart';

final quotesProvider = FutureProvider.autoDispose<QuotesModel>((ref) async {
  return await ref.read(quoteRepoProvider).fetchQuotes();
});

final randomQuoteProvider = FutureProvider.autoDispose<Quote>((ref) async {
  return await ref.read(quoteRepoProvider).fetchRandomQuote();
});