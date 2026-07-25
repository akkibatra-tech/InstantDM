import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class AudienceJoinView extends StatefulWidget {
  const AudienceJoinView({super.key});

  @override
  State<AudienceJoinView> createState() => _AudienceJoinViewState();
}

class _AudienceJoinViewState extends State<AudienceJoinView> {
  final _pinController = TextEditingController();
  final _nameController = TextEditingController();
  bool _hasJoined = false;

  @override
  void dispose() {
    _pinController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _onJoin() {
    if (_pinController.text.length == 6) {
      setState(() {
        _hasJoined = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Join Presentation'),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.p24,
          child: _hasJoined ? _buildLiveSlideViewer() : _buildJoinForm(),
        ),
      ),
    );
  }

  Widget _buildJoinForm() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.sensors_rounded, size: 64, color: AppColors.primary),
        AppSpacing.gap24,
        const Text(
          'Enter 6-Digit PIN',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        AppSpacing.gap8,
        const Text(
          'Enter the session PIN shown on the presenter\'s screen.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.darkTextSecondary),
        ),
        AppSpacing.gap32,
        AppTextField(
          controller: _pinController,
          label: 'Session PIN Code',
          hint: 'e.g. 884920',
          keyboardType: TextInputType.number,
          prefixIcon: Icons.pin_rounded,
        ),
        AppSpacing.gap16,
        AppTextField(
          controller: _nameController,
          label: 'Your Name (Optional)',
          hint: 'Anonymous Audience',
          prefixIcon: Icons.person_rounded,
        ),
        AppSpacing.gap24,
        AppButton(
          label: 'Join Session',
          onPressed: _onJoin,
        ),
      ],
    );
  }

  Widget _buildLiveSlideViewer() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Chip(
              avatar: const Icon(Icons.circle, color: AppColors.success, size: 10),
              label: Text('PIN: ${_pinController.text}'),
            ),
            const Text('Following Presenter Live', style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        AppSpacing.gap24,
        Expanded(
          child: GlassCard(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.slideshow_rounded, size: 80, color: AppColors.primary),
                  AppSpacing.gap16,
                  const Text('Slide 1 (Live Sync)', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ),
        AppSpacing.gap24,
        // Live Emoji Reaction Bar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _ReactionButton(emoji: '👏', onTap: () {}),
            _ReactionButton(emoji: '❤️', onTap: () {}),
            _ReactionButton(emoji: '💡', onTap: () {}),
            _ReactionButton(emoji: '❓', onTap: () {}),
            _ReactionButton(emoji: '🔥', onTap: () {}),
          ],
        ),
      ],
    );
  }
}

class _ReactionButton extends StatelessWidget {
  final String emoji;
  final VoidCallback onTap;

  const _ReactionButton({required this.emoji, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: AppSpacing.p12,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Text(emoji, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
