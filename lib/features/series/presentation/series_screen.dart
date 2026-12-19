import 'package:flutter/widgets.dart';

import '../../../shared/media/domain/media.dart';
import '../../../shared/media/presentation/catalog_view.dart';

class SeriesScreen extends StatelessWidget {
  const SeriesScreen({super.key});

  @override
  Widget build(BuildContext context) => const CatalogView(
    type: MediaType.series,
    emptyMessage: 'No series available.',
  );
}
