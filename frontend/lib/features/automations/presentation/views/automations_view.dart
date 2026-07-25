import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class AutomationsView extends StatelessWidget {
  const AutomationsView({super.key});

  void _createAutomation(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AppBottomSheet(
        title: 'New DM Automation Rule',
        child: Column(
          children: [
            const AppTextField(
              label: 'Automation Name',
              hint: 'e.g. Reel Comment to Free Guide',
            ),
            AppSpacing.gap16,
            const AppTextField(
              label: 'Trigger Keywords (comma separated)',
              hint: 'DEMO, FIT, PRICE',
            ),
            AppSpacing.gap16,
            const AppTextField(
              label: 'DM Response Message',
              hint: 'Hey {{user.name}}, here is your link: https://idm.link/fit',
              maxLines: 3,
            ),
            AppSpacing.gap24,
            AppButton(
              label: 'Publish & Activate Flow',
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Automation Engine'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createAutomation(context),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('New Automation', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.p20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Active Rules (1)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              AppSpacing.gap16,
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: AppSpacing.p8,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.bolt_rounded, color: AppColors.primary),
                        ),
                        AppSpacing.gap12,
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Reel Viral Comment DM',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'Comment Keywords: DEMO, FIT',
                                style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary),
                              ),
                            ],
                          ),
                        ),
                        Switch(value: true, onChanged: (val) {}),
                      ],
                    ),
                    AppSpacing.gap12,
                    const Divider(),
                    AppSpacing.gap8,
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total DMs Delivered:', style: TextStyle(fontSize: 13, color: AppColors.darkTextSecondary)),
                        Text('1,420 DMs', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.success)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
