import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class BillingView extends StatelessWidget {
  const BillingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscription & Quotas'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.p20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Active Plan Card
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('ACTIVE PLAN', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                        const Spacer(),
                        const Text('\$29 / month', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    AppSpacing.gap12,
                    const Text('Creator Pro Plan', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const Text('Renews automatically on Aug 25, 2026', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                    AppSpacing.gap20,
                    const Text('Monthly DM Usage (14.2%)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    AppSpacing.gap8,
                    LinearProgressIndicator(
                      value: 1420 / 10000,
                      backgroundColor: Colors.grey.withOpacity(0.2),
                      color: AppColors.primary,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    AppSpacing.gap8,
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('1,420 DMs sent', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                        Text('10,000 monthly limit', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
              AppSpacing.gap24,

              // Upgrade Plan Selection
              const Text('Available Plans', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              AppSpacing.gap12,
              _buildPlanOption(
                name: 'Starter Plan',
                price: '\$15 / mo',
                limits: '1 IG Account • 2,500 DMs/mo',
                isCurrent: false,
              ),
              AppSpacing.gap12,
              _buildPlanOption(
                name: 'Creator Pro Plan',
                price: '\$29 / mo',
                limits: '3 IG Accounts • 10,000 DMs/mo • Gemini AI Assistant',
                isCurrent: true,
              ),
              AppSpacing.gap12,
              _buildPlanOption(
                name: 'Agency & Brand Plan',
                price: '\$99 / mo',
                limits: '10 IG Accounts • 50,000 DMs/mo • Team Seats + RAG',
                isCurrent: false,
              ),
              AppSpacing.gap24,

              // Referral System Card
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.card_giftcard_rounded, color: AppColors.primary),
                        AppSpacing.gap8,
                        Text('Referral Program', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    AppSpacing.gap8,
                    const Text('Earn 20% recurring monthly commission for every creator you invite.', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                    AppSpacing.gap12,
                    Container(
                      padding: AppSpacing.p12,
                      decoration: BoxDecoration(
                        color: AppColors.darkSurface,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        children: [
                          Expanded(child: Text('https://instantdm.com/?ref=REF-ALEX2026', style: TextStyle(fontSize: 12, fontFamily: 'monospace'))),
                          Icon(Icons.copy_rounded, size: 18, color: AppColors.primary),
                        ],
                      ),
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

  Widget _buildPlanOption({required String name, required String price, required String limits, required bool isCurrent}) {
    return AppCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                AppSpacing.gap4,
                Text(limits, style: const TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              AppSpacing.gap4,
              if (isCurrent)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text('Current', style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold)),
                )
              else
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Upgrade'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
