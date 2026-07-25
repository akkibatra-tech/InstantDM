import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class ContactsView extends StatefulWidget {
  const ContactsView({super.key});

  @override
  State<ContactsView> createState() => _ContactsViewState();
}

class _ContactsViewState extends State<ContactsView> {
  final List<Map<String, dynamic>> _leads = [
    {
      'name': 'Alex Vance',
      'handle': '@alex_creator',
      'email': 'alex.vance@gmail.com',
      'phone': '+1 (555) 234-5678',
      'source': 'Trigger: VIP',
      'status': 'Hot Lead',
      'date': 'Jul 25, 2026',
    },
    {
      'name': 'Sarah Jenkins',
      'handle': '@sarah_design',
      'email': 'sarah@jenkinsdesign.io',
      'phone': '+1 (555) 987-6543',
      'source': 'Trigger: PRICE',
      'status': 'Converted',
      'date': 'Jul 25, 2026',
    },
    {
      'name': 'Jonathan Miller',
      'handle': '@tech_lead_jon',
      'email': 'jonathan@techpulse.net',
      'phone': '+1 (555) 456-7890',
      'source': 'Story Mention',
      'status': 'Qualified',
      'date': 'Jul 24, 2026',
    },
    {
      'name': 'Maria Gonzalez',
      'handle': '@fitness_coach_mora',
      'email': 'maria@fitlife.co',
      'phone': '+1 (555) 321-8765',
      'source': 'Trigger: DEMO',
      'status': 'New',
      'date': 'Jul 24, 2026',
    },
    {
      'name': 'David Chen',
      'handle': '@david_agency',
      'email': 'david@growthagency.org',
      'phone': '+1 (555) 654-0987',
      'source': 'Comment Reply',
      'status': 'Converted',
      'date': 'Jul 23, 2026',
    },
  ];

  void _exportCSV() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            Icon(Icons.file_download_done_rounded, color: Colors.white),
            SizedBox(width: 8),
            Text('Leads CSV file generated & exported! 📊'),
          ],
        ),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Captured Leads & Contacts', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded, color: AppColors.primary),
            onPressed: _exportCSV,
            tooltip: 'Export CSV',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.p20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Leads (${_leads.length})',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: _exportCSV,
                  icon: const Icon(Icons.file_download_rounded, size: 16),
                  label: const Text('Export CSV'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              ],
            ),
            AppSpacing.gap16,
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _leads.length,
              separatorBuilder: (context, index) => AppSpacing.gap12,
              itemBuilder: (context, index) {
                final lead = _leads[index];
                return Container(
                  padding: AppSpacing.p16,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.primary.withOpacity(0.2),
                        child: Text(
                          lead['name'][0],
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      AppSpacing.gap16,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  lead['name'],
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: lead['status'] == 'Converted'
                                        ? AppColors.success.withOpacity(0.15)
                                        : AppColors.primary.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    lead['status'],
                                    style: TextStyle(
                                      color: lead['status'] == 'Converted' ? AppColors.success : AppColors.primary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            AppSpacing.gap4,
                            Text(
                              lead['handle'],
                              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13),
                            ),
                            AppSpacing.gap4,
                            Row(
                              children: [
                                const Icon(Icons.email_outlined, size: 12, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text(lead['email'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                            AppSpacing.gap4,
                            Row(
                              children: [
                                const Icon(Icons.phone_outlined, size: 12, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text(lead['phone'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
