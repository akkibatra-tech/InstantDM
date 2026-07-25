import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';

class AiAgentSettingsView extends ConsumerStatefulWidget {
  const AiAgentSettingsView({super.key});

  @override
  ConsumerState<AiAgentSettingsView> createState() => _AiAgentSettingsViewState();
}

class _AiAgentSettingsViewState extends ConsumerState<AiAgentSettingsView> {
  bool _aiAutoPilotEnabled = true;
  String _selectedTone = 'Creator Hype & Friendly';
  bool _instagramConnected = true;

  final List<String> _tones = [
    'Creator Hype & Friendly',
    'Sales Specialist',
    'Professional & Direct',
    'Executive & Formal',
  ];

  void _onConnectInstagram() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Meta Graph API OAuth 2.0 initializing... Connecting to Instagram Business App (1608394360866168)'),
      ),
    );
  }

  void _onLogout() {
    ref.read(authControllerProvider.notifier).logout();
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Agent & Meta Settings', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.p20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Instagram Meta Connection Status Card
            Container(
              padding: AppSpacing.p16,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _instagramConnected ? AppColors.success.withOpacity(0.4) : Colors.red.withOpacity(0.4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.camera_alt_rounded, color: AppColors.secondary, size: 24),
                          AppSpacing.gap12,
                          const Text(
                            'Instagram Business Account',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _instagramConnected ? AppColors.success.withOpacity(0.15) : Colors.red.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          _instagramConnected ? 'Connected' : 'Disconnected',
                          style: TextStyle(
                            color: _instagramConnected ? AppColors.success : Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gap12,
                  const Text(
                    'Meta App ID: 1608394360866168\nLinked Handle: @instantdm_official',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  AppSpacing.gap16,
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: OutlinedButton.icon(
                      onPressed: _onConnectInstagram,
                      icon: const Icon(Icons.link_rounded),
                      label: Text(_instagramConnected ? 'Re-authorize Meta OAuth' : 'Connect Instagram Account'),
                    ),
                  ),
                ],
              ),
            ),
            AppSpacing.gap24,

            // Gemini AI Gateway Settings
            const Text(
              'Google Gemini 1.5 Flash AI Settings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            AppSpacing.gap12,

            Container(
              padding: AppSpacing.p16,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    value: _aiAutoPilotEnabled,
                    onChanged: (val) {
                      setState(() {
                        _aiAutoPilotEnabled = val;
                      });
                    },
                    title: const Text('Gemini AI Auto-Pilot', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Automatically draft or reply to DMs when keywords don\'t match explicit rules.'),
                    activeColor: AppColors.primary,
                  ),
                  const Divider(),
                  AppSpacing.gap12,
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('AI Response Tone & Persona', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  AppSpacing.gap8,
                  DropdownButtonFormField<String>(
                    value: _selectedTone,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                    items: _tones.map((tone) {
                      return DropdownMenuItem(
                        value: tone,
                        child: Text(tone),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedTone = val;
                        });
                      }
                    },
                  ),
                ],
              ),
            ),

            AppSpacing.gap32,

            // Account & Logout
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _onLogout,
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Log Out', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
