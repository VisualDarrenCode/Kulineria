import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Displays a bundled dish asset image decoded near its display size with error fallback.
class CulinaryImage extends StatelessWidget {
  const CulinaryImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.cacheWidth,
    this.cacheHeight,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.iconSize = 36,
  });

  final String imagePath;
  final double? width;
  final double? height;
  final int? cacheWidth;
  final int? cacheHeight;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final double dpr = MediaQuery.devicePixelRatioOf(context);
    final int? resolvedCacheWidth =
        cacheWidth ?? (width != null ? (width! * dpr).round() : null);
    final int? resolvedCacheHeight =
        cacheHeight ?? (height != null ? (height! * dpr).round() : null);

    Widget child = Image.asset(
      imagePath,
      width: width,
      height: height,
      cacheWidth: resolvedCacheWidth,
      cacheHeight: resolvedCacheHeight,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: palette.soft,
          alignment: Alignment.center,
          child: Icon(
            Icons.restaurant_rounded,
            size: iconSize,
            color: palette.hi,
          ),
        );
      },
    );

    if (borderRadius != null) {
      child = ClipRRect(borderRadius: borderRadius!, child: child);
    }
    return child;
  }
}
