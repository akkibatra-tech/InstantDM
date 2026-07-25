import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class ContactsView extends StatelessWidget {
  const ContactsView({super.key});

  void _exportCSV(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Downloading instantdm_leads_export.csv...'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lead Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded),
            onPressed: () => _exportCSV(context),
            tooltip: 'Export CSV',
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.p20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppTextField(
                hint: 'Search by handle, email, tag...',
                prefixIcon: Icons.search_rounded,
              ),
              AppSpacing.gap20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Captured Leads (2)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  TextButton.icon(
                    onPressed: () => _exportCSV(context),
                    icon: const Icon(Icons.file_download_outlined, size: 18),
                    label: const Text('Export CSV'),
                  ),
                ],
              ),
              AppSpacing.gap12,
              Expanded(
                child: ListView(
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                backgroundColor: AppColors.primary,
                                child: Text('SF', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ),
                              AppSpacing.gap12,
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('sarah_fit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    Text('sarah@fit.com • +1 555-019-2834', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text('Qualified', style: TextStyle(color: AppColors.success, fontSize: 11, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          AppSpacing.gap12,
                          const Text('Campaign: Reel Comment #FIT2026', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                          AppSpacing.gap8,
                          Wrap(
                            spacing: 6,
                            children: [
                              Chip(
                                label: const Text('High Ticket Lead', style: TextStyle(fontSize: 10)),
                                padding: EdgeInsets.zero,
                                visualDensity: VisualDensity.compact,
                              ),
                              Chip(
                                label: const Text('Course Interest', style: TextStyle(fontSize: 10)),
                                padding: EdgeInsets.zero,
                                visualDensity: VisualDensity.compact,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.gap16,
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                backgroundColor: Colors.teal,
                                child: Text('JD', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              ),
                              AppSpacing.gap12,
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('john_d2c', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    Text('john@d2c.com', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text('New Lead', style: TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                          AppSpacing.gap12,
                          const Text('Campaign: Story Mention #DISCOUNT', style: TextStyle(fontSize: 12, color: AppColors.darkTextSecondary)),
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
}
