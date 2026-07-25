import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';

class RecentPresentationsWidget extends StatelessWidget {
  const RecentPresentationsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final mockPresentations = [
      {'title': 'Q3 Product Strategy Pitch', 'slides': 12, 'updated': '2 hours ago'},
      {'title': 'Fintech Platform Architecture', 'slides': 18, 'updated': 'Yesterday'},
      {'title': 'Audience Engagement Workshop', 'slides': 8, 'updated': '3 days ago'},
    ];

    return Container(
      padding: AppSpacing.p20,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: AppRadius.r24,
        border: Border.all(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Presentations',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('View All'),
              ),
            ],
          ),
          AppSpacing.gap12,
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: mockPresentations.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = mockPresentations[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding: AppSpacing.p12,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: AppRadius.r12,
                  ),
                  child: const Icon(Icons.slideshow_rounded, color: AppColors.primary),
                ),
                title: Text(
                  item['title'] as String,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${item['slides']} slides • ${item['updated']}',
                  style: TextStyle(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {},
              );
            },
          ),
        ],
      ),
    );
  }
}
