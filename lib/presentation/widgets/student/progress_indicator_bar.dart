import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';

class ProgressIndicatorBar extends StatelessWidget {
  final double progress; // 0.0 to 100.0
  final String? label;

  const ProgressIndicatorBar({
    Key? key,
    required this.progress,
    this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: AppDimens.paddingS),
        ],
        ClipRRect(
          borderRadius: BorderRadius.circular(AppDimens.radiusM),
          child: LinearProgressIndicator(
            value: (progress / 100).clamp(0.0, 1.0),
            minHeight: 8,
            backgroundColor: AppColors.primaryLight,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
          ),
        ),
        if (label == null) ...[
          const SizedBox(height: AppDimens.paddingS),
          Text(
            '${progress.toStringAsFixed(0)}%',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ],
    );
  }
}
