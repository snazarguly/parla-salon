import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ParlaCard extends StatelessWidget {
  final Widget child;
  final double padding;
  final double radius;
  final bool hasStickerShadow;
  final Color? color;
  final Border? border;
  final List<BoxShadow>? customShadows;

  const ParlaCard({
    super.key,
    required this.child,
    this.padding = 16.0,
    this.radius = 12.0,
    this.hasStickerShadow = true,
    this.color,
    this.border,
    this.customShadows,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? AppColors.surface,
        borderRadius: BorderRadius.circular(radius),
        border: border ?? Border.all(color: AppColors.stickerOutline, width: 1),
        boxShadow: customShadows ?? (hasStickerShadow ? AppColors.kStickerShadow : AppColors.kShadowSm),
      ),
      padding: EdgeInsets.all(padding),
      child: child,
    );
  }
}
