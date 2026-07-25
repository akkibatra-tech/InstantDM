import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class AccountsView extends StatelessWidget {
  const AccountsView({super.key});

  void _connectInstagram(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Launching official Meta OAuth dialog...'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Instagram Accounts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.p20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: AppSpacing.p12,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF833AB4), Color(0xFFE1306C), Color(0xFFF77737)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 28),
                        ),
                        AppSpacing.gap16,
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Connect Instagram Account',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'Meta Graph API v19.0 Official Integration',
                                style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    AppSpacing.gap16,
                    const Text(
                      'Requires an Instagram Business or Creator account connected to an official Facebook Page.',
                      style: TextStyle(fontSize: 13, color: AppColors.darkTextSecondary),
                    ),
                    AppSpacing.gap20,
                    AppButton(
                      label: 'Connect with Meta OAuth',
                      icon: Icons.link_rounded,
                      onPressed: () => _connectInstagram(context),
                    ),
                  ],
                ),
              ),
              AppSpacing.gap24,
              const Text(
                'Connected Accounts (1)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              AppSpacing.gap12,
              AppCard(
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.primary,
                      child: Icon(Icons.person_rounded, color: Colors.white),
                    ),
                    AppSpacing.gap16,
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '@instantdm_demo_creator',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Status: Connected (60-day Token Active)',
                            style: TextStyle(fontSize: 12, color: AppColors.success),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.sync_rounded, color: AppColors.primary),
                      onPressed: () {},
                      tooltip: 'Reconnect Token',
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
