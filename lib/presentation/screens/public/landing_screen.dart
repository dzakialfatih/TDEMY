import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/constants/app_strings.dart';
import '../../widgets/common/app_button.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      appBar: AppBar(
        leading: Container(
          padding: const EdgeInsets.all(AppDimens.paddingM),
          child: const Icon(Icons.shield_outlined, color: AppColors.primary),
        ),
        title: const Text('TDEMY'),
        actions: [
          TextButton(
            onPressed: () => context.go('/login'),
            child: const Text(AppStrings.loginButton),
          ),
          const SizedBox(width: AppDimens.paddingL),
          AppButton(
            label: AppStrings.signUp,
            onPressed: () => context.go('/register'),
            width: 120,
          ),
          const SizedBox(width: AppDimens.paddingL),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.paddingXL,
                vertical: AppDimens.paddingXXL,
              ),
              child: Column(
                children: [
                  Text(
                    AppStrings.unlockYourPotential,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                  ),
                  const SizedBox(height: AppDimens.paddingXL),
                  Text(
                    AppStrings.landingDescription,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  const SizedBox(height: AppDimens.paddingXXL),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppButton(
                        label: AppStrings.browseCourses,
                        onPressed: () => context.go('/courses'),
                        width: 150,
                      ),
                      const SizedBox(width: AppDimens.paddingL),
                      AppButton(
                        label: AppStrings.getStarted,
                        variant: AppButtonVariant.outlined,
                        onPressed: () => context.go('/register'),
                        width: 130,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Features Section
            Container(
              color: AppColors.bgCard,
              padding: const EdgeInsets.all(AppDimens.paddingXXL),
              child: Column(
                children: [
                  Text(
                    '${AppStrings.whyChooseTdemy} ${AppStrings.tdemyBrand}?',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: AppDimens.paddingL),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: AppDimens.paddingL,
                    crossAxisSpacing: AppDimens.paddingL,
                    childAspectRatio: 1.0,
                    children: [
                      _FeatureCard(
                        icon: Icons.menu_book_outlined,
                        title: 'Structured Learning',
                        description: 'Organized course content',
                      ),
                      _FeatureCard(
                        icon: Icons.workspace_premium_outlined,
                        title: 'Certifications',
                        description: 'Earn certificates',
                      ),
                      _FeatureCard(
                        icon: Icons.access_time_outlined,
                        title: 'Learn Anytime',
                        description: 'Flexible access',
                      ),
                      _FeatureCard(
                        icon: Icons.security_outlined,
                        title: 'Secure Platform',
                        description: 'Data protection',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppDimens.paddingL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.iconBg,
                borderRadius: BorderRadius.circular(AppDimens.radiusL),
              ),
              child: Icon(icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(height: AppDimens.paddingM),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppDimens.paddingS),
            Text(
              description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
