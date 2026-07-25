import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class LivePollWidget extends StatefulWidget {
  const LivePollWidget({super.key});

  @override
  State<LivePollWidget> createState() => _LivePollWidgetState();
}

class _LivePollWidgetState extends State<LivePollWidget> {
  int? _selectedOptionIndex;

  final _options = [
    {'label': '100% Self-Hosted Open Source', 'votes': 42},
    {'label': 'Hybrid Cloud Integration', 'votes': 18},
    {'label': 'Serverless Microservices', 'votes': 12},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AppCard(
      padding: AppSpacing.p20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: AppSpacing.p8,
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.15),
                  borderRadius: AppRadius.r8,
                ),
                child: const Icon(Icons.poll_rounded, color: AppColors.accent, size: 20),
              ),
              AppSpacing.gap12,
              const Text('LIVE POLL', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.accent)),
            ],
          ),
          AppSpacing.gap12,
          const Text(
            'Which architecture component is most critical for your deployment?',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          AppSpacing.gap16,
          ...List.generate(_options.length, (index) {
            final option = _options[index];
            final isSelected = _selectedOptionIndex == index;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedOptionIndex = index;
                  });
                },
                borderRadius: AppRadius.r12,
                child: Container(
                  padding: AppSpacing.p16,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withOpacity(0.15)
                        : (isDark ? AppColors.darkSurface : AppColors.lightCard),
                    borderRadius: AppRadius.r12,
                    border: Border.all(
                      color: isSelected ? AppColors.primary : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        option['label'] as String,
                        style: TextStyle(
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? AppColors.primary : null,
                        ),
                      ),
                      if (isSelected)
                        const Icon(Icons.check_circle_rounded, color: AppColors.primary, size: 20),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
