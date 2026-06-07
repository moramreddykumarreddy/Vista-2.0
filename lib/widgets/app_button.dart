import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../config/app_typography.dart';

enum AppButtonVariant { primary, secondary, outlined, text, danger }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool fullWidth;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final double? width;
  final double height;
  final double borderRadius;
  final Color? textColor;
  final Color? borderColor;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.fullWidth = true,
    this.prefixIcon,
    this.suffixIcon,
    this.width,
    this.height = 52,
    this.borderRadius = 12,
    this.textColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null || isLoading;

    Color bgColor;
    Color fgColor;
    Color currentBorderColor;

    switch (variant) {
      case AppButtonVariant.primary:
        bgColor = isDisabled ? AppColors.accent.withOpacity(0.5) : AppColors.accent;
        fgColor = textColor ?? Colors.white;
        currentBorderColor = borderColor ?? Colors.transparent;
        break;
      case AppButtonVariant.secondary:
        bgColor = isDisabled ? AppColors.secondary.withOpacity(0.5) : AppColors.secondary;
        fgColor = textColor ?? Colors.white;
        currentBorderColor = borderColor ?? Colors.transparent;
        break;
      case AppButtonVariant.outlined:
        bgColor = Colors.transparent;
        fgColor = textColor ?? (isDisabled ? AppColors.accent.withOpacity(0.5) : AppColors.accent);
        currentBorderColor = borderColor ?? (isDisabled ? AppColors.accent.withOpacity(0.5) : AppColors.accent);
        break;
      case AppButtonVariant.text:
        bgColor = Colors.transparent;
        fgColor = textColor ?? (isDisabled ? AppColors.accent.withOpacity(0.5) : AppColors.accent);
        currentBorderColor = borderColor ?? Colors.transparent;
        break;
      case AppButtonVariant.danger:
        bgColor = isDisabled ? AppColors.error.withOpacity(0.5) : AppColors.error;
        fgColor = textColor ?? Colors.white;
        currentBorderColor = borderColor ?? Colors.transparent;
        break;
    }

    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: height,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: Material(
          color: bgColor,
          borderRadius: BorderRadius.circular(borderRadius),
          child: InkWell(
            onTap: isDisabled ? null : onPressed,
            borderRadius: BorderRadius.circular(borderRadius),
            child: Container(
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(color: currentBorderColor, width: variant == AppButtonVariant.outlined ? 1.5 : 0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
                children: [
                  if (isLoading) ...[
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(fgColor),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ] else ...[
                    if (prefixIcon != null) ...[
                      Icon(prefixIcon, color: fgColor, size: 20),
                      const SizedBox(width: 8),
                    ],
                  ],
                  Text(
                    label,
                    style: AppTypography.textTheme.labelLarge?.copyWith(color: fgColor),
                  ),
                  if (!isLoading && suffixIcon != null) ...[
                    const SizedBox(width: 8),
                    Icon(suffixIcon, color: fgColor, size: 20),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
