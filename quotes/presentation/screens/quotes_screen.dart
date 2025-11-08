import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/features/quotes/domain/quote_model.dart';
import 'package:internshipproject/features/quotes/presentation/providers/quote_providers.dart';

class QuotesScreen extends ConsumerWidget {
  const QuotesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quotesAsync = ref.watch(quotesProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(quotesProvider);
      },
      child: quotesAsync.when(
        data: (data) {
          return ListView.separated(
            itemBuilder: (context, index) {
              final quote = data.quotes[index];
              return _QuoteCard(quote: quote);
            },
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: data.quotes.length,
          );
        },
        error: (error, stackTrace) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Failed to load quotes: $error"),
            ElevatedButton(
              onPressed: () {
                ref.invalidate(quotesProvider);
              },
              child: const Text("Retry"),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _QuoteCard extends StatelessWidget {
  final Quote quote;
  const _QuoteCard({required this.quote});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.format_quote, size: 30, color: Colors.blueGrey),
            const SizedBox(height: 12),
            Text(
              quote.quote,
              style: const TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                height: 1.5,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '— ${quote.author}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}