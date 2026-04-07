library;

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class Skeleton extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;
  
  const Skeleton({
    super.key,
    this.width = double.infinity,
    this.height = 14,
    this.borderRadius = 4,
  });
  
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class CircleSkeleton extends StatelessWidget {
  final double size;
  
  const CircleSkeleton({
    super.key,
    this.size = 48,
  });
  
  @override
  Widget build(BuildContext context) {
    return Skeleton(
      width: size,
      height: size,
      borderRadius: size / 2,
    );
  }
}

class ListTileSkeleton extends StatelessWidget {
  final bool hasLeading;
  final bool hasTrailing;
  final int titleLines;
  final int subtitleLines;
  
  const ListTileSkeleton({
    super.key,
    this.hasLeading = true,
    this.hasTrailing = false,
    this.titleLines = 1,
    this.subtitleLines = 1,
  });
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          if (hasLeading) ...[
            const CircleSkeleton(),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < titleLines; i++) ...[
                  Skeleton(
                    width: i == titleLines - 1 ? 150 : double.infinity,
                    height: 14,
                  ),
                  if (i < titleLines - 1) const SizedBox(height: 8),
                ],
                if (subtitleLines > 0) ...[
                  const SizedBox(height: 8),
                  for (var i = 0; i < subtitleLines; i++) ...[
                    Skeleton(
                      width: i == subtitleLines - 1 ? 100 : double.infinity,
                      height: 12,
                    ),
                    if (i < subtitleLines - 1) const SizedBox(height: 6),
                  ],
                ],
              ],
            ),
          ),
          if (hasTrailing) ...[
            const SizedBox(width: 16),
            const Skeleton(width: 60, height: 24),
          ],
        ],
      ),
    );
  }
}

class CardSkeleton extends StatelessWidget {
  final double height;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  
  const CardSkeleton({
    super.key,
    this.height = 120,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.all(16),
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Skeleton(width: 150, height: 16),
          const SizedBox(height: 12),
          const Skeleton(height: 12),
          const SizedBox(height: 8),
          const Skeleton(width: 200, height: 12),
        ],
      ),
    );
  }
}

class GridSkeleton extends StatelessWidget {
  final int itemCount;
  final double itemHeight;
  final int crossAxisCount;
  final double spacing;
  
  const GridSkeleton({
    super.key,
    this.itemCount = 6,
    this.itemHeight = 150,
    this.crossAxisCount = 2,
    this.spacing = 16,
  });
  
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: (MediaQuery.of(context).size.width - spacing * (crossAxisCount + 1)) / (crossAxisCount * itemHeight),
      ),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Skeleton(
                  width: double.infinity,
                  height: double.infinity,
                  borderRadius: 12,
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Skeleton(width: 100, height: 14),
                    SizedBox(height: 4),
                    Skeleton(width: 60, height: 12),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
