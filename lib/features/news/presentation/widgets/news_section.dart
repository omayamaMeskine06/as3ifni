import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

import '../../data/models/news_item.dart';
import '../../logic/news_cubit.dart';

class NewsSection extends StatelessWidget {
  const NewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.news_latest,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: scheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          BlocBuilder<NewsCubit, Map<String, dynamic>>(
            builder: (context, state) {
              final status = state['status'];
              final items = List<NewsItem>.from(state['data'] as List);

              if (status == 'loading') {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (status == 'error') {
                return Column(
                  children: [
                    Text(l10n.news_error),
                    TextButton(
                      onPressed: () => context.read<NewsCubit>().load(),
                      child: Text(l10n.news_retry),
                    ),
                  ],
                );
              }

              if (items.isEmpty) return Text(l10n.news_empty);

              return Column(
                children: items.map((n) => _NewsCard(item: n)).toList(),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({required this.item});
  final NewsItem item;

  String _date(BuildContext context) {
    final parsed = DateTime.tryParse(item.publishedAt);
    if (parsed == null) return item.publishedAt;
    final locale = Localizations.localeOf(context).toString();
    return DateFormat.yMMMd(locale).format(parsed);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Current app language: 'en' or 'ar'.
    final lang = Localizations.localeOf(context).languageCode;
    final title = item.titleFor(lang);
    final summary = item.summaryFor(lang);
    final meta = [item.source, _date(context)]
        .where((s) => s.isNotEmpty)
        .join(' • ');

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Icons.newspaper_outlined,
                size: 26, color: scheme.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: scheme.onSurface,
                  ),
                ),
                if (summary.isNotEmpty) ...[
                  const SizedBox(height: 5),
                  Text(
                    summary,
                    style: TextStyle(
                      fontSize: 12,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
                if (meta.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    meta,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: scheme.primary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}