import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../domain/media.dart';
import 'poster_card.dart';

class PosterGrid extends StatelessWidget {
  const PosterGrid({
    super.key,
    required this.items,
    required this.onSelected,
    this.controller,
    this.physics,
    this.footer,
  }) : loading = false;

  const PosterGrid.loading({super.key})
    : items = const [],
      onSelected = null,
      controller = null,
      physics = null,
      footer = null,
      loading = true;

  final List<MediaSummary> items;
  final ValueChanged<MediaSummary>? onSelected;
  final ScrollController? controller;
  final ScrollPhysics? physics;
  final Widget? footer;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scaler = MediaQuery.textScalerOf(context);
    final titleHeight = scaler.scale(text.titleSmall!.fontSize!) * 1.25;
    final metadataHeight = scaler.scale(text.bodySmall!.fontSize!) * 1.25;
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 12.0;
        const inset = 16.0;
        final columns = constraints.maxWidth >= 600 ? 3 : 2;
        final width =
            (constraints.maxWidth - 2 * inset - (columns - 1) * gap) / columns;
        return CustomScrollView(
          controller: controller,
          physics: physics,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(inset),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: gap,
                  mainAxisSpacing: gap,
                  mainAxisExtent:
                      width * 1.5 + 16 + titleHeight * 2 + metadataHeight * 2,
                ),
                itemCount: loading ? columns * 2 : items.length,
                itemBuilder: (context, index) {
                  if (loading) return const _PosterSkeleton();
                  final item = items[index];
                  return PosterCard(
                    key: ValueKey(item.key),
                    media: item,
                    onTap: () => onSelected!(item),
                  );
                },
              ),
            ),
            if (footer case final Widget content)
              SliverToBoxAdapter(child: content),
          ],
        );
      },
    );
  }
}

class _PosterSkeleton extends StatelessWidget {
  const _PosterSkeleton();

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Skeletonizer.zone(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 2 / 3,
              child: Bone(borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(height: 8),
            const Bone.text(words: 2),
          ],
        ),
      ),
    );
  }
}
