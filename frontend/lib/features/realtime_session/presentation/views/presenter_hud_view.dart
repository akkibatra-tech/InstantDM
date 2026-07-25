import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/presenter_session_controller.dart';
import '../../domain/entities/session_entity.dart';

class PresenterHudView extends ConsumerWidget {
  const PresenterHudView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(presenterSessionControllerProvider);
    final controller = ref.read(presenterSessionControllerProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: AppSpacing.p12,
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.2),
                borderRadius: AppRadius.r8,
              ),
              child: Row(
                children: [
                  const Icon(Icons.circle, color: AppColors.success, size: 10),
                  AppSpacing.gap8,
                  Text(
                    'PIN: ${session.sessionPin}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ],
              ),
            ),
            AppSpacing.gap12,
            Container(
              padding: AppSpacing.p12,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.2),
                borderRadius: AppRadius.r8,
              ),
              child: Row(
                children: [
                  const Icon(Icons.people_rounded, color: AppColors.primary, size: 16),
                  AppSpacing.gap8,
                  Text(
                    '${session.audienceCount} Live',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              session.status == SessionStatus.live
                  ? Icons.pause_circle_filled_rounded
                  : Icons.play_circle_fill_rounded,
              color: AppColors.accent,
            ),
            onPressed: () {
              if (session.status == SessionStatus.live) {
                controller.pauseSession();
              } else {
                controller.resumeSession();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.stop_circle_rounded, color: AppColors.error),
            onPressed: controller.endSession,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.p24,
          child: Column(
            children: [
              // Main Slide Canvas Frame
              Expanded(
                flex: 3,
                child: GlassCard(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.slideshow_rounded, size: 64, color: AppColors.primary),
                        AppSpacing.gap16,
                        Text(
                          'Slide ${session.activeSlideIndex + 1}',
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        AppSpacing.gap8,
                        const Text(
                          'Q3 Financial Growth & Market Expansion Strategy',
                          style: TextStyle(fontSize: 16, color: AppColors.darkTextSecondary),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              AppSpacing.gap24,

              // Speaker Notes Teleprompter
              Expanded(
                flex: 2,
                child: AppCard(
                  padding: AppSpacing.p20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.notes_rounded, color: AppColors.accent, size: 20),
                          SizedBox(width: 8),
                          Text('Speaker Teleprompter Notes', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      AppSpacing.gap12,
                      Text(
                        'Highlight 42% YoY growth in revenue. Mention expansion into Asia-Pacific. Emphasize zero-cost vector search architecture.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              AppSpacing.gap24,

              // Speaker Navigation Controls
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: 'Previous',
                      icon: Icons.arrow_back_rounded,
                      onPressed: session.activeSlideIndex > 0 ? controller.previousSlide : null,
                      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightCard,
                      textColor: isDark ? Colors.white : AppColors.lightTextPrimary,
                    ),
                  ),
                  AppSpacing.gap16,
                  Expanded(
                    child: AppButton(
                      label: 'Next Slide',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: controller.nextSlide,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
