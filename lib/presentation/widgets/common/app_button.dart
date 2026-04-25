import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

enum AppButtonVariant { primary, outlined, danger, ghost }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final IconData? leadingIcon;
  final double? width;

  const AppButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.leadingIcon,
    this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null || isLoading;

    switch (variant) {
      case AppButtonVariant.primary:
        return SizedBox(
          width: width ?? double.infinity,
          child: ElevatedButton.icon(
            onPressed: isDisabled ? null : onPressed,
            icon: isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                      strokeWidth: 2,
                    ),
                  )
                : (leadingIcon != null ? Icon(leadingIcon, size: 18) : const SizedBox.shrink()),
            label: Text(label),
          ),
        );
      case AppButtonVariant.outlined:
        return SizedBox(
          width: width ?? double.infinity,
          child: OutlinedButton.icon(
            onPressed: isDisabled ? null : onPressed,
            icon: isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation(AppColors.primary),
                      strokeWidth: 2,
                    ),
                  )
                : (leadingIcon != null
                    ? Icon(leadingIcon, size: 18, color: AppColors.primaryDark)
                    : const SizedBox.shrink()),
            label: Text(label),
          ),
        );
      case AppButtonVariant.danger:
        return SizedBox(
          width: width ?? double.infinity,
          child: ElevatedButton.icon(
            onPressed: isDisabled ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.dangerLight,
              foregroundColor: AppColors.danger,
            ),
            icon: isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation(AppColors.danger),
                      strokeWidth: 2,
                    ),
                  )
                : (leadingIcon != null ? Icon(leadingIcon, size: 18) : const SizedBox.shrink()),
            label: Text(label),
          ),
        );
      case AppButtonVariant.ghost:
        return SizedBox(
          width: width ?? double.infinity,
          child: TextButton.icon(
            onPressed: isDisabled ? null : onPressed,
            icon: leadingIcon != null
                ? Icon(leadingIcon, size: 18, color: AppColors.primary)
                : const SizedBox.shrink(),
            label: Text(
              label,
              style: const TextStyle(color: AppColors.primary),
            ),
          ),
        );
    }
  }
}
