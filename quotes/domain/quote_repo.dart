import 'package:internshipproject/features/quotes/domain/quote_model.dart';

abstract class QuoteRepo {
  Future<QuotesModel> fetchQuotes();
  Future<Quote> fetchRandomQuote();
}