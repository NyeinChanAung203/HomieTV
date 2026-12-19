import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/errors/api_failure.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/content_status.dart';
import '../../../shared/media/domain/media.dart';
import '../../../shared/media/presentation/catalog_controller.dart';
import '../../../shared/media/presentation/media_navigation.dart';
import '../../../shared/media/presentation/poster_card.dart';
import '../../../shared/media/presentation/trending_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static Future<void> _refreshAll(WidgetRef ref) => Future.wait([
    _refreshSafely(
      () => ref.read(trendingProvider(MediaType.movie).notifier).refresh(),
    ),
    _refreshSafely(
      () => ref.read(trendingProvider(MediaType.series).notifier).refresh(),
    ),
    _refreshSafely(
      () => ref
          .read(catalogProvider(catalogQuery(MediaType.movie)).notifier)
          .refresh(),
    ),
    _refreshSafely(
      () => ref
          .read(catalogProvider(catalogQuery(MediaType.series)).notifier)
          .refresh(),
    ),
  ]);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RefreshIndicator(
      onRefresh: () => _refreshAll(ref),
      child: const CustomScrollView(
        key: PageStorageKey('home'),
        physics: AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: _FeaturedSection(),
            ),
          ),
          SliverToBoxAdapter(child: _TrendingRail(type: MediaType.movie)),
          SliverToBoxAdapter(child: _TrendingRail(type: MediaType.series)),
          SliverToBoxAdapter(child: _CatalogPreview(type: MediaType.movie)),
          SliverToBoxAdapter(child: _CatalogPreview(type: MediaType.series)),
          SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

Future<void> _refreshSafely(Future<void> Function() refresh) async {
  try {
    await refresh();
  } catch (_) {
    // The section keeps its previous content or shows its own retry state.
  }
}

String _failureMessage(Object? error, String subject) => switch (error) {
  ApiFailure(kind: ApiFailureKind.offline) => 'Network unavailable.',
  _ => 'Couldn’t load $subject.',
};

class _FeaturedSection extends ConsumerWidget {
  const _FeaturedSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movieState = ref.watch(trendingProvider(MediaType.movie));
    final seriesState = ref.watch(trendingProvider(MediaType.series));
    final movie = _firstUsable(movieState.value?.items);
    if (movie != null) return _FeaturedBanner(media: movie);

    final series = _firstUsable(seriesState.value?.items);
    if (!movieState.isLoading && series != null) {
      return _FeaturedBanner(media: series);
    }
    if (movieState.isLoading || seriesState.isLoading) {
      return const _BannerSkeleton();
    }

    final failures = <MediaType>[
      if (movieState.hasError) MediaType.movie,
      if (seriesState.hasError) MediaType.series,
    ];
    if (failures.isNotEmpty) {
      final error = movieState.hasError ? movieState.error : seriesState.error;
      return _SectionPanel(
        child: ContentStatus.retry(
          message: _failureMessage(error, 'featured titles'),
          onRetry: () => Future.wait([
            for (final type in failures)
              _refreshSafely(
                () => ref.read(trendingProvider(type).notifier).refresh(),
              ),
          ]),
        ),
      );
    }
    return const _SectionPanel(
      child: ContentStatus(message: 'No featured titles available.'),
    );
  }
}

MediaSummary? _firstUsable(List<MediaSummary>? items) {
  if (items == null) return null;
  for (final item in items) {
    if (_isUsable(item)) return item;
  }
  return null;
}

bool _isUsable(MediaSummary item) {
  if (item.title.trim().isEmpty) return false;
  final uri = Uri.tryParse(item.poster);
  return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
}

class _FeaturedBanner extends StatelessWidget {
  const _FeaturedBanner({required this.media});

  final MediaSummary media;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final typeLabel = media.key.type == MediaType.movie ? 'Movie' : 'Series';
    final rating = double.tryParse(media.rating);
    final hasRating = rating != null && rating > 0 && rating <= 10;
    final year = media.year.trim();

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Positioned.fill(child: _BannerImage(url: media.poster)),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.45, 1.0],
                  colors: [
                    Color(0x330B0D12),
                    Color(0xB30B0D12),
                    Color(0xF20B0D12),
                  ],
                ),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 240),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: appAccent,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Text(
                            typeLabel,
                            style: text.bodySmall?.copyWith(
                              color: appBackground,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      if (year.isNotEmpty)
                        Text(
                          year,
                          style: text.bodySmall?.copyWith(color: appText),
                        ),
                      Text(
                        hasRating ? '★ ${media.rating}' : 'Unrated',
                        style: text.bodySmall?.copyWith(
                          color: hasRating ? appRating : appSecondaryText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    media.title,
                    style: text.headlineSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => openMediaDetails(context, media),
                    child: const Text('View details'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerImage extends StatelessWidget {
  const _BannerImage({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(url);
    final valid = uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
    final fallback = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
      child: Center(
        child: Icon(
          Icons.image_outlined,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
    if (!valid) return ExcludeSemantics(child: fallback);
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;
          if (!width.isFinite || width <= 0) {
            return CachedNetworkImage(
              imageUrl: url,
              fit: BoxFit.cover,
              placeholder: (context, url) => fallback,
              errorWidget: (context, url, error) => fallback,
            );
          }
          final coverHeight = height.isFinite && height > 0
              ? math.max(height, width * 1.5)
              : width * 1.5;
          final cacheWidth = math.max(
            1,
            (width * MediaQuery.devicePixelRatioOf(context)).ceil(),
          );
          return ClipRect(
            child: OverflowBox(
              maxWidth: width,
              minWidth: width,
              maxHeight: coverHeight,
              minHeight: coverHeight,
              alignment: Alignment.center,
              child: SizedBox(
                width: width,
                height: coverHeight,
                child: CachedNetworkImage(
                  imageUrl: url,
                  fit: BoxFit.cover,
                  memCacheWidth: cacheWidth,
                  placeholder: (context, url) => fallback,
                  errorWidget: (context, url, error) => fallback,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _BannerSkeleton extends StatelessWidget {
  const _BannerSkeleton();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading featured title',
      child: ExcludeSemantics(
        child: Skeletonizer.zone(
          child: SizedBox(
            height: 240,
            child: Bone(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
    );
  }
}

class _TrendingRail extends ConsumerWidget {
  const _TrendingRail({required this.type});

  final MediaType type;

  String get _title =>
      type == MediaType.movie ? 'Trending Movies' : 'Trending Series';

  String get _subject =>
      type == MediaType.movie ? 'trending movies' : 'trending series';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = trendingProvider(type);
    final trending = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    Future<void> retry() async {
      try {
        await controller.refresh();
      } catch (_) {
        // The error state is rendered by this section.
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(
          title: _title,
          actionLabel: 'See all',
          actionSemanticLabel: 'See all $_title',
          onAction: () => openTrending(context, type),
        ),
        trending.when(
          skipError: true,
          loading: () => _RailSkeleton(label: 'Loading $_title'),
          error: (error, _) => _SectionPanel(
            child: ContentStatus.retry(
              message: _failureMessage(error, _subject),
              onRetry: retry,
            ),
          ),
          data: (state) => state.items.isEmpty
              ? _SectionPanel(
                  child: ContentStatus(message: 'No $_subject available.'),
                )
              : _MediaRail(items: state.items),
        ),
      ],
    );
  }
}

class _CatalogPreview extends ConsumerWidget {
  const _CatalogPreview({required this.type});

  final MediaType type;

  String get _title => type == MediaType.movie ? 'Movies' : 'Series';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = catalogProvider(catalogQuery(type));
    final catalog = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    Future<void> retry() async {
      try {
        await controller.refresh();
      } catch (_) {
        // The error state is rendered by this section.
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(
          title: _title,
          actionLabel: 'See all',
          actionSemanticLabel: 'See all $_title',
          onAction: () => StatefulNavigationShell.of(
            context,
          ).goBranch(type == MediaType.movie ? 1 : 2),
        ),
        catalog.when(
          skipError: true,
          loading: () => _RailSkeleton(label: 'Loading $_title'),
          error: (error, _) => _SectionPanel(
            child: ContentStatus.retry(
              message: _failureMessage(error, _title.toLowerCase()),
              onRetry: retry,
            ),
          ),
          data: (state) => state.page.items.isEmpty
              ? _SectionPanel(
                  child: ContentStatus(
                    message: 'No ${_title.toLowerCase()} available.',
                  ),
                )
              : _MediaRail(items: state.page.items),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.actionSemanticLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final String actionSemanticLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: Theme.of(context).textTheme.titleLarge),
          ),
          const SizedBox(width: 8),
          Semantics(
            button: true,
            label: actionSemanticLabel,
            onTap: onAction,
            excludeSemantics: true,
            child: TextButton(
              style: TextButton.styleFrom(
                minimumSize: const Size(48, 48),
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              onPressed: onAction,
              child: Text(actionLabel),
            ),
          ),
        ],
      ),
    );
  }
}

class _MediaRail extends StatelessWidget {
  const _MediaRail({required this.items});

  final List<MediaSummary> items;

  @override
  Widget build(BuildContext context) {
    final dimensions = _RailDimensions.of(context);
    return SizedBox(
      height: dimensions.height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final media = items[index];
          return SizedBox(
            width: dimensions.width,
            child: PosterCard(
              key: ValueKey(media.key),
              media: media,
              onTap: () => openMediaDetails(context, media),
            ),
          );
        },
      ),
    );
  }
}

class _RailDimensions {
  const _RailDimensions({required this.width, required this.height});

  factory _RailDimensions.of(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final text = Theme.of(context).textTheme;
    final titleHeight = scaler.scale(text.titleSmall!.fontSize!) * 1.25;
    final metadataHeight = scaler.scale(text.bodySmall!.fontSize!) * 1.25;
    final width = MediaQuery.sizeOf(context).width >= 600 ? 156.0 : 132.0;
    final height = width * 1.5 + 16 + titleHeight * 2 + metadataHeight * 2;
    return _RailDimensions(width: width, height: height);
  }

  final double width;
  final double height;
}

class _RailSkeleton extends StatelessWidget {
  const _RailSkeleton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final dimensions = _RailDimensions.of(context);
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: Skeletonizer.zone(
          child: SizedBox(
            height: dimensions.height,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 4,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) => SizedBox(
                width: dimensions.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AspectRatio(
                      aspectRatio: 2 / 3,
                      child: Bone(borderRadius: BorderRadius.circular(10)),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: dimensions.height - dimensions.width * 1.5 - 12,
                      child: Bone(borderRadius: BorderRadius.circular(4)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionPanel extends StatelessWidget {
  const _SectionPanel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: appSurface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: child,
        ),
      ),
    );
  }
}
