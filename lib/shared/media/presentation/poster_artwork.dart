import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PosterArtwork extends StatelessWidget {
  const PosterArtwork({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(url);
    final valid = uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
    return AspectRatio(
      aspectRatio: 2 / 3,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ExcludeSemantics(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final cacheWidth = width.isFinite && width > 0
                  ? (width * MediaQuery.devicePixelRatioOf(context)).ceil()
                  : null;
              return valid
                  ? CachedNetworkImage(
                      imageUrl: url,
                      fit: BoxFit.cover,
                      memCacheWidth: cacheWidth,
                      placeholder: (context, url) => const PosterPlaceholder(),
                      errorWidget: (context, url, error) =>
                          const PosterPlaceholder(showIcon: true),
                    )
                  : const PosterPlaceholder(showIcon: true);
            },
          ),
        ),
      ),
    );
  }
}

class PosterPlaceholder extends StatelessWidget {
  const PosterPlaceholder({super.key, this.showIcon = false});

  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colors.surfaceContainerHigh,
      child: showIcon
          ? Center(
              child: Icon(Icons.image_outlined, color: colors.onSurfaceVariant),
            )
          : null,
    );
  }
}
