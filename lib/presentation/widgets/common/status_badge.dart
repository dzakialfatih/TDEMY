import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge(this.status, {Key? key}) : super(key: key);

  Map<String, Map<String, Color>> get _statusColors {
    return {
      'published': {'bg': AppColors.successLight, 'text': AppColors.success},
      'live': {'bg': AppColors.successLight, 'text': AppColors.success},
      'active': {'bg': AppColors.successLight, 'text': AppColors.success},
      'completed': {'bg': AppColors.successLight, 'text': AppColors.success},
      'draft': {'bg': AppColors.warningLight, 'text': AppColors.warning},
      'in_progress': {'bg': AppColors.infoLight, 'text': AppColors.info},
      'not_started': {'bg': Color(0xFFF3F4F6), 'text': AppColors.textMuted},
      'inactive': {'bg': AppColors.dangerLight, 'text': AppColors.danger},
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = _statusColors[status] ??
        _statusColors['not_started']!;
    final bgColor = colors['bg']!;
    final textColor = colors['text']!;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.paddingM,
        vertical: AppDimens.paddingXS,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppDimens.radiusS),
      ),
      child: Text(
        status.toUpperCase().replaceAll('_', ' '),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
              fontSize: 10,
            ),
      ),
    );
  }
}
