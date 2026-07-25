import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';

class QuickActionsBar extends StatelessWidget {
  const QuickActionsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        AppSpacing.gap12,
        Row(
          children: [
            Expanded(
              child: _ActionButton(
                label: 'AI Generate Deck',
                icon: Icons.auto_awesome_rounded,
                color: AppColors.primary,
                onTap: () {},
              ),
            ),
            AppSpacing.gap12,
            Expanded(
              child: _ActionButton(
                label: 'Start Live Session',
                icon: Icons.sensors_rounded,
                color: AppColors.secondary,
                onTap: () {},
              ),
            ),
            AppSpacing.gap12,
            Expanded(
              child: _ActionButton(
                label: 'Import PDF',
                icon: Icons.upload_file_rounded,
                color: AppColors.accent,
                onTap: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.r16,
      child: Container(
        padding: AppSpacing.p16,
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: AppRadius.r16,
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column,
        // Wait, let's keep clean simple child column layout
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            AppSpacing.gap8,
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
