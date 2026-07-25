import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/audience_experience_controller.dart';
import 'widgets/live_poll_widget.dart';
import 'widgets/qna_dialog_widget.dart';

class AudiencePresentationView extends ConsumerWidget {
  const AudiencePresentationView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(audienceExperienceControllerProvider);
    final controller = ref.read(audienceExperienceControllerProvider.notifier);
    final isBookmarked = state.bookmarkedSlideIds.contains('slide_1');

    return Scaffold(
      appBar: AppBar(
        title: const Text('InstantDM Live Audience Viewer'),
        actions: [
          IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
              color: isBookmarked ? AppColors.accent : null,
            ),
            onPressed: () => controller.toggleBookmark('slide_1'),
          ),
          IconButton(
            icon: const Icon(Icons.question_answer_rounded),
            onPressed: () {
              AppBottomSheet.show(
                context: context,
                child: const QnaDialogWidget(),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.p24,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Synchronized Slide Canvas
                SizedBox(
                  height: 320,
                  child: GlassCard(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.slideshow_rounded, size: 64, color: AppColors.primary),
                          AppSpacing.gap16,
                          const Text(
                            'Slide 1: High-Level Architecture',
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                AppSpacing.gap24,
                const LivePollWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
