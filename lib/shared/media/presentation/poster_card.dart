import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../domain/media.dart';
import 'poster_artwork.dart';

class PosterCard extends StatelessWidget {
  const PosterCard({super.key, required this.media, required this.onTap});

  final MediaSummary media;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final rating = double.tryParse(media.rating);
    final hasRating = rating != null && rating > 0 && rating <= 10;
    final metadata = [
      if (media.year.trim().isNotEmpty) media.year,
      if (media.key.type == MediaType.movie &&
          (media.resolution?.trim().isNotEmpty ?? false))
        media.resolution!,
      if (media.key.type == MediaType.series && media.seasons != null)
        media.seasons == 1 ? '1 season' : '${media.seasons} seasons',
    ];
    final ratingLabel = hasRating
        ? 'Rating ${media.rating}'
        : 'Rating unavailable';
    return Semantics(
      button: true,
      label: [media.title, ...metadata, ratingLabel].join(', '),
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          excludeFromSemantics: true,
          borderRadius: BorderRadius.circular(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PosterArtwork(url: media.poster),
              const SizedBox(height: 8),
              Text(
                media.title,
                style: text.titleSmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                metadata.join(' · '),
                style: text.bodySmall?.copyWith(color: appSecondaryText),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                hasRating ? '★ ${media.rating}' : 'Unrated',
                style: text.bodySmall?.copyWith(
                  color: hasRating ? appRating : appSecondaryText,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
