import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/presentation_list_controller.dart';
import '../controllers/presentation_state.dart';

class PresentationListView extends ConsumerWidget {
  const PresentationListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(presentationListControllerProvider);
    final controller = ref.read(presentationListControllerProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Presentations', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(
              state.favoritesOnly ? Icons.star_rounded : Icons.star_outline_rounded,
              color: state.favoritesOnly ? AppColors.accent : null,
            ),
            onPressed: controller.toggleFavoritesFilter,
          ),
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.p24,
          child: Column(
            children: [
              AppTextField(
                label: 'Search Decks',
                hint: 'Filter by title, tag, or topic...',
                prefixIcon: Icons.search_rounded,
                onChanged: controller.updateSearchQuery,
              ),
              AppSpacing.gap24,
              Expanded(
                child: _buildBody(context, state),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, PresentationState state) {
    if (state.status == PresentationStateStatus.loading) {
      return const AppLoadingIndicator();
    }

    if (state.items.isEmpty) {
      return AppEmptyState(
        icon: Icons.slideshow_rounded,
        title: 'No Presentations Found',
        description: 'Upload a PDF deck or generate a new pitch deck using Gemini AI.',
        actionLabel: 'Upload Document',
        onAction: () {},
      );
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView.separated(
      itemCount: state.items.length,
      separatorBuilder: (_, __) => AppSpacing.gap16,
      itemBuilder: (context, index) {
        final item = state.items[index];
        return AppCard(
          padding: AppSpacing.p16,
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.12),
                  borderRadius: AppRadius.r12,
                ),
                child: const Icon(Icons.slideshow_rounded, color: AppColors.primary, size: 32),
              ),
              AppSpacing.gap16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    AppSpacing.gap4,
                    Text(
                      '${item.slideCount} slides • PIN: ${item.pinCode ?? "N/A"}',
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  item.isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: item.isFavorite ? AppColors.accent : null,
                ),
                onPressed: () {},
              ),
            ],
          ),
        );
      },
    );
  }
}
