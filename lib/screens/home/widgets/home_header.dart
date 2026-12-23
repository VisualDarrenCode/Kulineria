import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Pinned frosted top bar for HomeScreen wrapped in a RepaintBoundary.
class FrostedHomeHeaderDelegate extends SliverPersistentHeaderDelegate {
  const FrostedHomeHeaderDelegate({
    required this.height,
    required this.topPadding,
    required this.child,
  });

  final double height;
  final double topPadding;
  final Widget child;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final palette = AppColors.of(context);
    return RepaintBoundary(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            color: palette.bg.withValues(alpha: 0.82),
            padding: EdgeInsets.only(top: topPadding),
            child: child,
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant FrostedHomeHeaderDelegate oldDelegate) {
    return height != oldDelegate.height ||
        topPadding != oldDelegate.topPadding ||
        child != oldDelegate.child;
  }
}
