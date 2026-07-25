import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class AdminView extends StatefulWidget {
  const AdminView({super.key});

  @override
  State<AdminView> createState() => _AdminViewState();
}

class _AdminViewState extends State<AdminView> {
  bool _flagGemini = true;
  bool _flagStripe = false;
  bool _flagVector = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin System Portal'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.p20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // System Health & MRR Overview
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.admin_panel_settings_rounded, color: AppColors.primary),
                        AppSpacing.gap8,
                        Text('System Overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Spacer(),
                        Text('100% Operational', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                    AppSpacing.gap16,
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Platform MRR', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                            Text('\$18,450', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Active Users', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                            Text('1,850', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Total DMs', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                            Text('1.28M', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              AppSpacing.gap24,

              // Global Feature Flags
              const Text('Global System Feature Flags', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              AppSpacing.gap12,
              AppCard(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Gemini 1.5 Flash AI Engine'),
                      subtitle: const Text('Powers automatic fallback DM replies'),
                      value: _flagGemini,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        setState(() => _flagGemini = val);
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('PostgreSQL Vector RAG Search'),
                      subtitle: const Text('Native pgvector knowledge base ingestion'),
                      value: _flagVector,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        setState(() => _flagVector = val);
                      },
                    ),
                    const Divider(),
                    SwitchListTile(
                      title: const Text('In-DM Stripe Payment Links'),
                      subtitle: const Text('Feature flag for upcoming commerce rollout'),
                      value: _flagStripe,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        setState(() => _flagStripe = val);
                      },
                    ),
                  ],
                ),
              ),
              AppSpacing.gap24,

              // Realtime System Audit Logs Inspector
              const Text('Realtime System Audit Logs', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              AppSpacing.gap12,
              AppCard(
                child: Column(
                  children: [
                    _buildLogTile('INFO', 'meta_webhook', 'Meta Webhook batch: 142 events in 42ms', '13:45:00'),
                    const Divider(),
                    _buildLogTile('WARN', 'token_renew', 'Token for @fitness_brand expiring in 6 days', '13:30:00'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogTile(String level, String service, String message, String time) {
    final isWarn = level == 'WARN';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: (isWarn ? AppColors.accent : AppColors.primary).withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(level, style: TextStyle(color: isWarn ? AppColors.accent : AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          AppSpacing.gap8,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message, style: const TextStyle(fontSize: 13)),
                Text('Service: $service • $time', style: const TextStyle(fontSize: 11, color: AppColors.darkTextSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
