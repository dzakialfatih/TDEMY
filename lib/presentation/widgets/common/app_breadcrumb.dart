import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';

class AppBreadcrumb extends StatelessWidget {
  final List<_BreadcrumbItem> items;

  const AppBreadcrumb({Key? key, required this.items}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          items.length,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimens.paddingS),
            child: Row(
              children: [
                if (index > 0)
                  const Icon(Icons.chevron_right, size: 16, color: AppColors.textMuted),
                if (index > 0)
                  const SizedBox(width: AppDimens.paddingS),
                items[index].onTap != null
                    ? InkWell(
                        onTap: items[index].onTap,
                        child: Text(
                          items[index].label,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                      )
                    : Text(
                        items[index].label,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BreadcrumbItem {
  final String label;
  final VoidCallback? onTap;

  const _BreadcrumbItem({
    required this.label,
    VoidCallback? onTap,
  }) : onTap = onTap;
}
