import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class AIAgentView extends StatefulWidget {
  const AIAgentView({super.key});

  @override
  State<AIAgentView> createState() => _AIAgentViewState();
}

class _AIAgentViewState extends State<AIAgentView> {
  bool _isAiEnabled = false;
  final _promptController = TextEditingController(
    text: 'You are an enthusiastic brand assistant. Answer queries politely in Hinglish or English.',
  );

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  void _saveAIConfig() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isAiEnabled ? 'AI Assistant activated!' : 'AI Assistant disabled. Pure keyword rules active.'),
        backgroundColor: _isAiEnabled ? AppColors.success : AppColors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Agent (Optional)'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.p20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Optional AI Banner
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.psychology_rounded, color: AppColors.primary, size: 28),
                        AppSpacing.gap12,
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Optional Gemini 1.5 Flash AI', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              Text('InstantDM functions 100% without AI enabled', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                            ],
                          ),
                        ),
                        Switch(
                          value: _isAiEnabled,
                          activeColor: AppColors.primary,
                          onChanged: (val) {
                            setState(() {
                              _isAiEnabled = val;
                            });
                          },
                        ),
                      ],
                    ),
                    AppSpacing.gap16,
                    Text(
                      _isAiEnabled
                          ? 'AI Status: ACTIVE — Fallback DM replies, Hinglish intent detection, and suggested replies enabled.'
                          : 'AI Status: DISABLED — Platform is operating in 100% rule-based keyword mode.',
                      style: TextStyle(
                        fontSize: 13,
                        color: _isAiEnabled ? AppColors.success : AppColors.darkTextSecondary,
                        fontWeight: _isAiEnabled ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
              AppSpacing.gap24,

              if (_isAiEnabled) ...[
                const Text('Brand Persona & System Prompt', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                AppSpacing.gap12,
                AppTextField(
                  controller: _promptController,
                  label: 'System Instructions',
                  hint: 'Define brand tone and negative constraints...',
                  maxLines: 4,
                ),
                AppSpacing.gap20,
                const Text('Language & Intent Capabilities', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                AppSpacing.gap12,
                AppCard(
                  child: Column(
                    children: [
                      _buildFeatureRow('Hinglish & Regional Detection', 'Understands "Price kitna hai", "Enroll kaise karein"'),
                      const Divider(),
                      _buildFeatureRow('Intent Classification', 'Buying, Price Query, Support, or Spam'),
                      const Divider(),
                      _buildFeatureRow('Suggested Replies in Inbox', 'Provides 1-tap reply suggestions to human agents'),
                    ],
                  ),
                ),
                AppSpacing.gap24,
                AppButton(
                  label: 'Save AI Configuration',
                  onPressed: _saveAIConfig,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline_rounded, color: AppColors.success, size: 20),
          AppSpacing.gap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
