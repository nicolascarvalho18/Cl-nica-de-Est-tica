import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      color: const Color(0xFF150F0D), // Very dark brown/black luxury tone
      child: Column(
        children: [
          Text(
            'LUMIÈRE',
            style: AppTextStyles.titleMedium.copyWith(
              color: AppColors.offWhite,
              letterSpacing: 6,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.normal,
            ),
          ),
          const SizedBox(height: 32),
          // Navigation Links
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _FooterLink(label: 'SERVICES'),
              const SizedBox(width: 24),
              _FooterLink(label: 'TREATMENTS'),
              const SizedBox(width: 24),
              _FooterLink(label: 'CONTACT'),
            ],
          ),
          const SizedBox(height: 48),
          // Clean Divider
          Container(
            height: 1,
            width: 40,
            color: AppColors.terracota.withOpacity(0.3),
          ),
          const SizedBox(height: 24),
          // Copyright
          Text(
            '© 2026 LUMIÈRE ESTÉTICA. ALL RIGHTS RESERVED.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.grey.withOpacity(0.6),
              fontSize: 10,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;

  const _FooterLink({required this.label});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Text(
        label,
        style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.offWhite.withOpacity(0.8),
          fontSize: 12,
          letterSpacing: 1.5,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
