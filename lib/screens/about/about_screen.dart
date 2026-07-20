import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';

class TeamMember {
  final String name;
  final String studentId;
  final String role;
  final String? email;

  const TeamMember({
    required this.name,
    required this.studentId,
    required this.role,
    this.email,
  });
}

const List<TeamMember> teamMembers = [
  TeamMember(
    name: 'Nahida Mohosen',
    studentId: 'Roll: 789830',
    role: '',
    email: 'nahida6236@gmail.com',
  ),
  TeamMember(
    name: 'Fathama AKter Nory',
    studentId: 'Roll: 789831',
    role: '',
    email: 'nory48632@gmail.com',
  ),
  TeamMember(
      name: 'Than Than One Rakhine Nane',
      studentId: 'Roll: 789837',
      role: '',
      email: 'nenerakhine@gmail.com'),
  TeamMember(
      name: 'Sumaia Akter',
      studentId: 'Roll: 789823',
      role: '',
      email: 'sanjida3118@gmail.com'),
  TeamMember(
      name: 'Moly Rakhine',
      studentId: 'Roll: 789808',
      role: '',
      email: 'mollyrakhine103@gmail.com'),
];

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.screenPadding),
        children: [
          Center(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    AppStrings.appLogoPath,
                    width: 88,
                    height: 88,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceM),
                Text(
                  AppStrings.appName,
                  style: AppTextStyles.heading1(context),
                ),
                const SizedBox(height: 4),
                Text(
                  AppStrings.appTagline,
                  style: AppTextStyles.bodyText(context),
                ),
                const SizedBox(height: 4),
                Text('Version 1.0.0', style: AppTextStyles.caption(context)),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceL),
          _SectionCard(
            title: 'Technologies Used',
            child: Column(
              children: const [
                _InfoTile(
                  icon: Icons.flutter_dash_rounded,
                  label: 'Flutter SDK',
                  value: '3.x',
                ),
                _InfoTile(
                  icon: Icons.storage_rounded,
                  label: 'Local Database',
                  value: 'Hive',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          _SectionCard(
            title: AppStrings.developedBy,
            child: const _InfoTile(
              icon: Icons.code_rounded,
              label: 'Code Queens Team',
              value: '',
            ),
          ),
          const SizedBox(height: AppDimensions.spaceM),
          Text(AppStrings.teamTitle, style: AppTextStyles.heading2(context)),
          const SizedBox(height: AppDimensions.spaceS),
          ...teamMembers.map((member) => _TeamMemberCard(member: member)),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.cardPadding),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        border:
            isDark ? Border.all(color: Colors.white.withOpacity(0.07)) : null,
        boxShadow: [
          BoxShadow(
            color:
                isDark ? AppColors.cardShadowDark : AppColors.cardShadowLight,
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.cardTitle(context)),
          const SizedBox(height: AppDimensions.spaceS),
          child,
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: AppDimensions.iconM, color: AppColors.primary),
          const SizedBox(width: AppDimensions.spaceS),
          Expanded(child: Text(label, style: AppTextStyles.bodyText(context))),
          Text(
            value,
            style: AppTextStyles.bodyText(
              context,
            ).copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _TeamMemberCard extends StatelessWidget {
  final TeamMember member;
  const _TeamMemberCard({required this.member});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spaceS),
      padding: const EdgeInsets.all(AppDimensions.cardPadding),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        border:
            isDark ? Border.all(color: Colors.white.withOpacity(0.07)) : null,
        boxShadow: [
          BoxShadow(
            color:
                isDark ? AppColors.cardShadowDark : AppColors.cardShadowLight,
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary.withOpacity(0.12),
            child: Text(
              member.name.isNotEmpty ? member.name[0].toUpperCase() : '?',
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.name, style: AppTextStyles.cardTitle(context)),
                Text(
                  '${member.role} • ${member.studentId}',
                  style: AppTextStyles.caption(context),
                ),
                if (member.email != null)
                  Text(
                    member.email!,
                    style: AppTextStyles.caption(
                      context,
                    ).copyWith(color: AppColors.primary),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
