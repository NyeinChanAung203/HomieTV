import 'package:flutter/widgets.dart';

import '../../../shared/media/domain/media.dart';
import '../../../shared/media/presentation/catalog_view.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) => const CatalogView(
    type: MediaType.movie,
    emptyMessage: 'No movies available.',
  );
}
