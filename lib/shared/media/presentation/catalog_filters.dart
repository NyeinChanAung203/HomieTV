import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/media.dart';
import 'catalog_controller.dart';

final catalogFilterOptionsProvider = FutureProvider.autoDispose
    .family<List<NamedMediaFilter>, MediaType>((ref, type) {
      final repository = ref.watch(mediaRepositoryProvider);
      return repository.fetchGenres(type);
    }, retry: (_, _) => null);

final catalogFiltersProvider =
    NotifierProvider.family<
      CatalogFiltersController,
      CatalogFilters,
      MediaType
    >(CatalogFiltersController.new);

class CatalogFiltersController extends Notifier<CatalogFilters> {
  CatalogFiltersController(MediaType _);

  @override
  CatalogFilters build() => const CatalogFilters();

  void apply(CatalogFilters filters) => state = filters;
}

class CatalogFilters {
  const CatalogFilters({this.genre});

  final NamedMediaFilter? genre;

  bool get isActive => genre != null;

  bool matches(MediaSummary item) {
    final genreId = genre?.id;
    return genreId == null ||
        item.categories.any((category) => category.id == genreId);
  }
}
