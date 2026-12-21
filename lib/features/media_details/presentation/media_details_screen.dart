import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/content_status.dart';
import '../../../shared/media/presentation/catalog_controller.dart';
import '../../../shared/media/domain/media.dart';
import '../../../shared/media/presentation/poster_artwork.dart';
import '../../watchlist/presentation/watchlist_controller.dart';

final mediaDetailProvider = FutureProvider.autoDispose
    .family<MediaDetail, ({MediaKey key, String slug})>(
      (ref, request) => ref
          .watch(mediaRepositoryProvider)
          .fetchDetails(request.key, request.slug),
      retry: (_, _) => null,
    );

class MediaDetailsScreen extends ConsumerStatefulWidget {
  const MediaDetailsScreen({super.key, required this.media});

  final MediaSummary media;

  @override
  ConsumerState<MediaDetailsScreen> createState() => _MediaDetailsScreenState();
}

class _MediaDetailsScreenState extends ConsumerState<MediaDetailsScreen> {
  var _pending = false;
  int _seasonIndex = 0;

  MediaSummary get media => widget.media;

  Future<void> _toggleWatchlist(bool saved) async {
    if (_pending) return;
    setState(() => _pending = true);
    try {
      final controller = ref.read(watchlistProvider.notifier);
      if (saved) {
        await controller.remove(media.key);
      } else {
        await controller.add(media);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved ? 'Removed from watchlist.' : 'Added to watchlist.',
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Couldn’t update your watchlist.')),
      );
    } finally {
      if (mounted) setState(() => _pending = false);
    }
  }

  Future<void> _openDownload(MediaDownloadLink link) async {
    final uri = Uri.tryParse(link.url);
    var launched = false;
    if (uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty) {
      try {
        launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (_) {
        launched = false;
      }
    }
    if (launched || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Couldn’t open the download link.')),
    );
  }

  Future<void> _showEpisodeDownloads(MediaEpisode episode) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Download · Episode ${episode.number}',
                style: Theme.of(sheetContext).textTheme.titleLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Flexible(
                child: SingleChildScrollView(
                  child: _DownloadLinks(
                    links: episode.downloads,
                    onTap: (link) {
                      Navigator.of(sheetContext).pop();
                      _openDownload(link);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final request = mediaDetailProvider((
      key: widget.media.key,
      slug: widget.media.slug.trim(),
    ));
    final response = widget.media.slug.trim().isEmpty
        ? null
        : ref.watch(request);
    if (response?.isLoading == true) {
      return _buildLoading();
    }
    if (response?.hasError == true) {
      return _buildError(() => ref.invalidate(request));
    }
    final rich = response?.value;
    final media = rich?.summary ?? widget.media;
    final watchlist = ref.watch(watchlistProvider);
    final saved =
        watchlist.value?.any((item) => item.key == media.key) ?? false;
    final text = Theme.of(context).textTheme;
    final typeLabel = media.key.type == MediaType.movie ? 'Movie' : 'Series';
    final rating = double.tryParse(media.rating);
    final hasRating = rating != null && rating > 0 && rating <= 10;
    final resolution = media.resolution?.trim();
    final facts = <({String label, String value, Color? color})>[
      (label: 'Type', value: typeLabel, color: null),
      (
        label: 'Year',
        value: media.year.trim().isEmpty ? 'Unavailable' : media.year,
        color: null,
      ),
      (
        label: 'Rating',
        value: hasRating ? '★ ${media.rating}' : 'Unrated',
        color: hasRating ? appRating : null,
      ),
      if (int.tryParse(rich?.runtime ?? '') case final minutes?
          when minutes > 0)
        (label: 'Runtime', value: '$minutes min', color: null),
      if (rich?.releaseDate case final date? when date.isNotEmpty)
        (label: 'Release date', value: date, color: null),
      if (media.key.type == MediaType.movie &&
          resolution != null &&
          resolution.isNotEmpty)
        (label: 'Resolution', value: resolution, color: null),
      if (media.key.type == MediaType.series && media.seasons != null)
        (
          label: 'Seasons',
          value: media.seasons == 1 ? '1 season' : '${media.seasons} seasons',
          color: null,
        ),
    ];

    final poster = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 220),
      child: Semantics(
        image: true,
        label: '${media.title} poster',
        child: ExcludeSemantics(child: PosterArtwork(url: media.poster)),
      ),
    );

    final watchlistAction = saved
        ? OutlinedButton.icon(
            style: OutlinedButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: watchlist.isLoading || _pending
                ? null
                : () => _toggleWatchlist(true),
            icon: const Icon(Icons.bookmark_remove_outlined),
            label: const Text('Remove from Watchlist'),
          )
        : FilledButton.icon(
            onPressed: watchlist.isLoading || _pending
                ? null
                : () => _toggleWatchlist(false),
            icon: const Icon(Icons.bookmark_add_outlined),
            label: const Text('Add to Watchlist'),
          );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final fact in facts)
              _Fact(label: fact.label, value: fact.value, color: fact.color),
          ],
        ),
        const SizedBox(height: 20),
        watchlistAction,
        const SizedBox(height: 24),
        if (rich?.originalTitle case final title?
            when title.trim().isNotEmpty && title != media.title)
          Text(title, style: text.titleMedium),
        if (rich?.tagline case final tagline? when tagline.trim().isNotEmpty)
          Text(tagline),
        Text('Categories', style: text.titleLarge),
        const SizedBox(height: 12),
        if (media.categories.isEmpty)
          Text(
            'No categories listed.',
            style: text.bodyMedium?.copyWith(color: appSecondaryText),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in media.categories)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: appElevatedSurface,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Text(category.name, style: text.bodyMedium),
                  ),
                ),
            ],
          ),
        if (rich != null) ...[
          if (rich.tags.isNotEmpty)
            _DetailsSection(title: 'Tags', child: Text(rich.tags.join(' · '))),
          if (rich.overview case final overview?
              when overview.trim().isNotEmpty)
            _DetailsSection(title: 'Overview', child: Text(overview.trim())),
          if (rich.downloads.isNotEmpty)
            _DetailsSection(
              title: 'Downloads',
              child: _DownloadLinks(
                links: rich.downloads,
                onTap: _openDownload,
              ),
            ),
          if (rich.directors.isNotEmpty)
            _DetailsSection(
              title: 'Directors',
              child: Text(rich.directors.join(', ')),
            ),
          if (rich.cast.isNotEmpty)
            _DetailsSection(
              title: 'Cast',
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final credit in rich.cast)
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: SizedBox(
                          width: 132,
                          child: Column(
                            children: [
                              AspectRatio(
                                aspectRatio: 1,
                                child: _DetailImage(
                                  url: credit.image,
                                  aspectRatio: 2 / 3,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(credit.name, textAlign: TextAlign.center),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          if (rich.seasons.isNotEmpty)
            _DetailsSection(title: 'Episodes', child: _episodes(rich.seasons)),
        ],
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(media.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 600;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (rich != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            _DetailImage(
                              url: rich.backdrop,
                              fallbackUrl: media.poster,
                              aspectRatio: 16 / 9,
                              fallbackAspectRatio: 2 / 3,
                            ),
                            const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, appBackground],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (wide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        poster,
                        const SizedBox(width: 24),
                        Expanded(child: details),
                      ],
                    )
                  else ...[
                    if (rich == null) Center(child: poster),
                    if (rich == null) const SizedBox(height: 24),
                    details,
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildError(VoidCallback onRetry) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.media.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ContentStatus.retry(
            message: 'Couldn’t load details.',
            onRetry: onRetry,
          ),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.media.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _DetailsSkeleton(wide: constraints.maxWidth >= 600),
            );
          },
        ),
      ),
    );
  }

  Widget _episodes(List<MediaSeason> seasons) {
    final selected = _seasonIndex < seasons.length ? _seasonIndex : 0;
    final episodes = seasons[selected].episodes;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<int>(
          key: ValueKey(selected),
          initialValue: selected,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Season'),
          items: [
            for (final (index, season) in seasons.indexed)
              DropdownMenuItem(value: index, child: Text(season.name)),
          ],
          onChanged: (index) {
            if (index != null) setState(() => _seasonIndex = index);
          },
        ),
        if (episodes.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('No episodes listed.'),
          ),
        for (final episode in episodes)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: SizedBox(
              width: 56,
              height: 48,
              child: _DetailImage(url: episode.poster, aspectRatio: 16 / 9),
            ),
            title: Text('${episode.number}. ${episode.name}'),
            subtitle: Text(
              [
                if (episode.airDate case final date? when date.isNotEmpty) date,
                if (int.tryParse(episode.runtime ?? '') case final minutes?
                    when minutes > 0)
                  '$minutes min',
              ].join(' · '),
            ),
            trailing: episode.downloads.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Download episode',
                    icon: const Icon(Icons.download_outlined),
                    onPressed: () => _showEpisodeDownloads(episode),
                  ),
          ),
      ],
    );
  }
}

class _DetailsSkeleton extends StatelessWidget {
  const _DetailsSkeleton({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final poster = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 220),
      child: AspectRatio(
        aspectRatio: 2 / 3,
        child: Bone(borderRadius: BorderRadius.circular(10)),
      ),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _Fact(label: 'Type', value: 'Movie'),
            _Fact(label: 'Year', value: '2024'),
            _Fact(label: 'Rating', value: '★ 8.0'),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: 190,
          height: 48,
          child: Bone(borderRadius: BorderRadius.circular(24)),
        ),
        const SizedBox(height: 24),
        Text('Categories', style: text.titleLarge),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final category in const ['Action', 'Drama', 'Thriller'])
              DecoratedBox(
                decoration: BoxDecoration(
                  color: appElevatedSurface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Text(category, style: text.bodyMedium),
                ),
              ),
          ],
        ),
        const _DetailsSection(
          title: 'Overview',
          child: Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
            'Sed do eiusmod tempor incididunt ut labore et dolore magna '
            'aliqua. Ut enim ad minim veniam, quis nostrud exercitation.',
          ),
        ),
        const _DetailsSection(
          title: 'Downloads',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _DownloadLinkTile(
                link: (
                  serverName: 'Server',
                  url: '',
                  size: '1.8 GB',
                  quality: 'WEB-DL',
                  resolution: '1080p',
                  viewable: 'Free',
                ),
              ),
              SizedBox(height: 8),
              _DownloadLinkTile(
                link: (
                  serverName: 'Server',
                  url: '',
                  size: '1.1 GB',
                  quality: 'WEB-DL',
                  resolution: '720p',
                  viewable: 'Free',
                ),
              ),
            ],
          ),
        ),
        _DetailsSection(
          title: 'Cast',
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var index = 0; index < 4; index++)
                  const Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: SizedBox(
                      width: 132,
                      child: Column(
                        children: [
                          AspectRatio(aspectRatio: 1, child: Bone()),
                          SizedBox(height: 6),
                          Text('Actor Name', textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );

    return Semantics(
      label: 'Loading details',
      child: ExcludeSemantics(
        child: Skeletonizer(
          enabled: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Bone(borderRadius: BorderRadius.circular(10)),
              ),
              const SizedBox(height: 16),
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    poster,
                    const SizedBox(width: 24),
                    Expanded(child: details),
                  ],
                )
              else
                details,
            ],
          ),
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: appSurface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: text.bodySmall?.copyWith(color: appSecondaryText),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: text.titleSmall?.copyWith(color: color ?? appText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailsSection extends StatelessWidget {
  const _DetailsSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        child,
      ],
    ),
  );
}

class _DownloadLinks extends StatelessWidget {
  const _DownloadLinks({required this.links, required this.onTap});

  final List<MediaDownloadLink> links;
  final ValueChanged<MediaDownloadLink> onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, link) in links.indexed) ...[
          if (index > 0) const SizedBox(height: 8),
          _DownloadLinkTile(link: link, onTap: () => onTap(link)),
        ],
      ],
    );
  }
}

class _DownloadLinkTile extends StatelessWidget {
  const _DownloadLinkTile({required this.link, this.onTap});

  final MediaDownloadLink link;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final details = [
      if (link.quality case final quality? when quality.trim().isNotEmpty)
        quality.trim(),
      if (link.resolution case final resolution?
          when resolution.trim().isNotEmpty)
        resolution.trim(),
      if (link.size case final size? when size.trim().isNotEmpty) size.trim(),
    ];
    final server = link.serverName.trim().isEmpty
        ? 'Download'
        : link.serverName.trim();
    final semanticLabel = details.isEmpty
        ? 'Download from $server'
        : 'Download from $server, ${details.join(', ')}';
    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: Material(
        color: appSurface,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                const Icon(Icons.download_outlined, color: appSecondaryText),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(server, style: text.titleSmall),
                      if (details.isNotEmpty)
                        Text(details.join(' · '), style: text.bodySmall),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.open_in_new,
                  size: 18,
                  color: appSecondaryText,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailImage extends StatelessWidget {
  const _DetailImage({
    this.url,
    this.fallbackUrl,
    this.aspectRatio,
    this.fallbackAspectRatio,
  });

  final String? url;
  final String? fallbackUrl;
  final double? aspectRatio;
  final double? fallbackAspectRatio;

  @override
  Widget build(BuildContext context) {
    final uri = _validUri(url);
    if (uri == null) return _fallback();
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;
        final aspect = aspectRatio;
        if (!width.isFinite || !height.isFinite || width <= 0 || height <= 0) {
          return _image(uri, null);
        }
        if (aspect == null || aspect <= 0) {
          final cacheWidth = math.max(
            1,
            (width * MediaQuery.devicePixelRatioOf(context)).ceil(),
          );
          return _image(uri, cacheWidth);
        }
        final boxAspect = width / height;
        final double coverWidth;
        final double coverHeight;
        if (aspect < boxAspect) {
          coverWidth = width;
          coverHeight = width / aspect;
        } else {
          coverHeight = height;
          coverWidth = height * aspect;
        }
        final cacheWidth = math.max(
          1,
          (coverWidth * MediaQuery.devicePixelRatioOf(context)).ceil(),
        );
        return ClipRect(
          child: OverflowBox(
            minWidth: coverWidth,
            maxWidth: coverWidth,
            minHeight: coverHeight,
            maxHeight: coverHeight,
            alignment: Alignment.center,
            child: SizedBox(
              width: coverWidth,
              height: coverHeight,
              child: _image(uri, cacheWidth),
            ),
          ),
        );
      },
    );
  }

  Widget _image(Uri uri, int? cacheWidth) => CachedNetworkImage(
    imageUrl: uri.toString(),
    fit: BoxFit.cover,
    memCacheWidth: cacheWidth,
    placeholder: (_, _) => const PosterPlaceholder(),
    errorWidget: (_, _, _) => _fallback(),
  );

  Widget _fallback() {
    final fallback = fallbackUrl;
    if (fallback == null) return const PosterPlaceholder(showIcon: true);
    return _DetailImage(
      url: fallback,
      aspectRatio: fallbackAspectRatio ?? aspectRatio,
    );
  }

  static Uri? _validUri(String? value) {
    final uri = Uri.tryParse(value ?? '');
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.path.endsWith('null')) {
      return null;
    }
    return uri;
  }
}
