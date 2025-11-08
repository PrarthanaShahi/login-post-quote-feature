import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/features/auth/presentation/provider/auth_dependency_provider.dart';
import 'package:internshipproject/features/quotes/data/quote_repo_impl.dart';
import 'package:internshipproject/features/quotes/domain/quote_repo.dart';

final quoteRepoProvider = Provider<QuoteRepo>((ref) {
  return QuoteRepoImpl(ref.watch(dioProvider));
});