import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/theme/theme_controller.dart';
import '../about/about_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.screenPadding),
        children: [
          Text('Appearance', style: AppTextStyles.heading2(context)),
          const SizedBox(height: AppDimensions.spaceS),
          ValueListenableBuilder<ThemeMode>(
            valueListenable: ThemeController.themeMode,
            builder: (context, mode, _) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
                ),
                child: Column(
                  children: [
                    RadioListTile<ThemeMode>(
                      value: ThemeMode.light,
                      groupValue: mode,
                      title: const Text(AppStrings.lightMode),
                      secondary: const Icon(Icons.light_mode_outlined),
                      activeColor: AppColors.primary,
                      onChanged: (v) => ThemeController.themeMode.value = v!,
                    ),
                    RadioListTile<ThemeMode>(
                      value: ThemeMode.dark,
                      groupValue: mode,
                      title: const Text(AppStrings.darkMode),
                      secondary: const Icon(Icons.dark_mode_outlined),
                      activeColor: AppColors.primary,
                      onChanged: (v) => ThemeController.themeMode.value = v!,
                    ),
                    RadioListTile<ThemeMode>(
                      value: ThemeMode.system,
                      groupValue: mode,
                      title: const Text(AppStrings.systemTheme),
                      secondary: const Icon(Icons.brightness_auto_outlined),
                      activeColor: AppColors.primary,
                      onChanged: (v) => ThemeController.themeMode.value = v!,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.spaceL),
          Text('General', style: AppTextStyles.heading2(context)),
          const SizedBox(height: AppDimensions.spaceS),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text(AppStrings.aboutMenu),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AboutScreen()),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text(AppStrings.privacyPolicy),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.cardRadius,
                          ),
                        ),
                        title: const Text(AppStrings.privacyPolicy),
                        content: const Text(
                          'This app stores all notes locally on your device using Hive. '
                          'No data is collected, transmitted, or shared with any third party.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.numbers_rounded),
                  title: const Text(AppStrings.appVersion),
                  trailing: Text(
                    '1.0.0',
                    style: AppTextStyles.caption(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
