import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../domain/media.dart';

void openMediaDetails(BuildContext context, MediaSummary media) {
  context.pushNamed<void>(
    'details',
    pathParameters: {
      'type': media.key.type.name,
      'id': media.key.id.toString(),
    },
    extra: media,
  );
}

void openTrending(BuildContext context, MediaType type) {
  context.pushNamed<void>(
    'trending',
    pathParameters: {'type': type == MediaType.movie ? 'movies' : 'series'},
  );
}
