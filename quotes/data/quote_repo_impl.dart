import 'package:dio/dio.dart';
import 'package:internshipproject/features/quotes/domain/quote_model.dart';
import 'package:internshipproject/features/quotes/domain/quote_repo.dart';

class QuoteRepoImpl implements QuoteRepo {
  final Dio _dio;

  QuoteRepoImpl(this._dio);

  @override
  Future<QuotesModel> fetchQuotes() async {
    final response = await _dio.get('https://dummyjson.com/quotes?limit=30');
    return QuotesModel.fromJson(response.data);
  }

  @override
  Future<Quote> fetchRandomQuote() async {
    final response = await _dio.get('https://dummyjson.com/quotes/random');
    return Quote.fromJson(response.data);
  }
}