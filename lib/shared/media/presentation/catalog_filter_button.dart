import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/content_status.dart';
import '../domain/media.dart';
import 'catalog_filters.dart';

class CatalogFilterButton extends ConsumerWidget {
  const CatalogFilterButton({super.key, required this.type});

  final MediaType type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = catalogFiltersProvider(type);
    final filters = ref.watch(provider);
    return IconButton(
      tooltip: filters.isActive ? 'Filters (active)' : 'Filters',
      icon: Badge(
        isLabelVisible: filters.isActive,
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: const Icon(Icons.tune),
      ),
      onPressed: () async {
        final selection = await showModalBottomSheet<CatalogFilters>(
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: true,
          builder: (context) =>
              _CatalogFilterSheet(type: type, initialSelection: filters),
        );
        if (context.mounted && selection != null) {
          ref.read(provider.notifier).apply(selection);
        }
      },
    );
  }
}

class _CatalogFilterSheet extends ConsumerStatefulWidget {
  const _CatalogFilterSheet({
    required this.type,
    required this.initialSelection,
  });

  final MediaType type;
  final CatalogFilters initialSelection;

  @override
  ConsumerState<_CatalogFilterSheet> createState() =>
      _CatalogFilterSheetState();
}

class _CatalogFilterSheetState extends ConsumerState<_CatalogFilterSheet> {
  late CatalogFilters _draft = widget.initialSelection;

  @override
  Widget build(BuildContext context) {
    final provider = catalogFilterOptionsProvider(widget.type);
    final options = ref.watch(provider);
    final text = Theme.of(context).textTheme;
    return FractionallySizedBox(
      heightFactor: 0.9,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.type == MediaType.movie
                        ? 'Movie genres'
                        : 'Series genres',
                    style: text.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: 'Close filters',
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text('Counts are catalog totals.'),
            const SizedBox(height: 12),
            Expanded(
              child: options.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(
                    semanticsLabel: 'Loading filters',
                  ),
                ),
                error: (_, _) => ContentStatus.retry(
                  message: 'Couldn’t load filters.',
                  onRetry: () => ref.invalidate(provider),
                ),
                data: (genres) => ListView(
                  children: [
                    Text('Genres', style: text.titleMedium),
                    _choices([
                      for (final genre in genres)
                        ChoiceChip(
                          label: Text('${genre.name} (${genre.count})'),
                          selected: _draft.genre?.id == genre.id,
                          onSelected: (selected) => setState(() {
                            _draft = CatalogFilters(
                              genre: selected ? genre : null,
                            );
                          }),
                        ),
                    ]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 12,
              children: [
                TextButton(
                  style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                  onPressed: _draft.isActive
                      ? () => setState(() => _draft = const CatalogFilters())
                      : null,
                  child: const Text('Reset'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(_draft),
                  child: const Text('Apply'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _choices(List<Widget> choices) => choices.isEmpty
      ? const Text('No options available.')
      : Wrap(spacing: 8, runSpacing: 4, children: choices);
}
