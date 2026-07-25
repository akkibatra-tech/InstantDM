import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/audience_experience_controller.dart';

class QnaDialogWidget extends ConsumerStatefulWidget {
  const QnaDialogWidget({super.key});

  @override
  ConsumerState<QnaDialogWidget> createState() => _QnaDialogWidgetState();
}

class _QnaDialogWidgetState extends ConsumerState<QnaDialogWidget> {
  final _questionController = TextEditingController();

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_questionController.text.trim().isNotEmpty) {
      ref
          .read(audienceExperienceControllerProvider.notifier)
          .submitQuestion(_questionController.text.trim());
      _questionController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(audienceExperienceControllerProvider);
    final controller = ref.read(audienceExperienceControllerProvider.notifier);

    return SizedBox(
      height: 500,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Audience Q&A',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          AppSpacing.gap16,
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: _questionController,
                  label: 'Ask the Presenter',
                  hint: 'Type a question...',
                ),
              ),
              AppSpacing.gap12,
              Padding(
                padding: const EdgeInsets.only(top: 24.0),
                child: AppButton(
                  label: 'Ask',
                  width: 80,
                  onPressed: _onSubmit,
                ),
              ),
            ],
          ),
          AppSpacing.gap24,
          Expanded(
            child: ListView.separated(
              itemCount: state.qnaList.length,
              separatorBuilder: (_, __) => AppSpacing.gap12,
              itemBuilder: (context, index) {
                final item = state.qnaList[index];
                return AppCard(
                  padding: AppSpacing.p16,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.questionText,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          item.userHasUpvoted ? Icons.thumb_up_rounded : Icons.thumb_up_outlined,
                          color: item.userHasUpvoted ? AppColors.primary : null,
                        ),
                        onPressed: () => controller.upvoteQuestion(item.id),
                      ),
                      Text(
                        '${item.upvotesCount}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
