import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

enum ParlaButtonType { primary, secondary, dark, outlined }

class ParlaButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ParlaButtonType type;
  final bool isLoading;
  final Widget? icon;
  final double? width;
  final double height;

  const ParlaButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ParlaButtonType.primary,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = 52,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color fgColor;
    BorderSide border = BorderSide.none;

    switch (type) {
      case ParlaButtonType.primary:
        bgColor = AppColors.primary;
        fgColor = AppColors.surface;
        break;
      case ParlaButtonType.secondary:
        bgColor = AppColors.secondary;
        fgColor = AppColors.surface;
        break;
      case ParlaButtonType.dark:
        bgColor = AppColors.darkButton;
        fgColor = AppColors.surface;
        break;
      case ParlaButtonType.outlined:
        bgColor = Colors.transparent;
        fgColor = AppColors.textPrimary;
        border = const BorderSide(color: AppColors.border, width: 1.5);
        break;
    }

    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: bgColor,
      foregroundColor: fgColor,
      elevation: type == ParlaButtonType.outlined ? 0 : 2,
      shadowColor: type == ParlaButtonType.outlined
          ? Colors.transparent
          : AppColors.shadowInk.withOpacity(0.12),
      minimumSize: Size(width ?? double.infinity, height),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
        side: border,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    );

    Widget content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null && !isLoading) ...[
          icon!,
          const SizedBox(width: 8),
        ],
        if (isLoading)
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(fgColor),
            ),
          )
        else
          Text(
            text,
            style: AppTextStyles.labelLarge.copyWith(color: fgColor),
          ),
      ],
    );

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: ElevatedButton(
        style: buttonStyle,
        onPressed: isLoading ? null : onPressed,
        child: content,
      ),
    );
  }
}
