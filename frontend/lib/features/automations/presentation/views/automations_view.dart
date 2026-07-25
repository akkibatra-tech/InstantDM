import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class AutomationsView extends StatefulWidget {
  const AutomationsView({super.key});

  @override
  State<AutomationsView> createState() => _AutomationsViewState();
}

class _AutomationsViewState extends State<AutomationsView> {
  final List<Map<String, dynamic>> _rules = [
    {
      'id': 'rule_1',
      'name': 'Price Info Auto-DM',
      'keyword': 'PRICE',
      'trigger_type': 'Keyword Match',
      'response': 'Hey {username}! Here is our pricing catalog: https://instantdm.ai/pricing 🔥',
      'is_active': true,
      'triggered_count': 142,
    },
    {
      'id': 'rule_2',
      'name': 'VIP Pass Lead Capture',
      'keyword': 'VIP',
      'trigger_type': 'Keyword Match',
      'response': 'Welcome to the VIP Club, {username}! Tap here to claim your badge: https://instantdm.ai/vip 🎟️',
      'is_active': true,
      'triggered_count': 89,
    },
    {
      'id': 'rule_3',
      'name': 'Story Mention Thank You',
      'keyword': '@mention',
      'trigger_type': 'Story Mention',
      'response': 'Thanks for mentioning us in your story @{username}! Here is a 15% discount coupon: INSTANT15 🎁',
      'is_active': true,
      'triggered_count': 56,
    },
    {
      'id': 'rule_4',
      'name': 'Demo Reel Comment Reply',
      'keyword': 'DEMO',
      'trigger_type': 'Post Comment',
      'response': 'Sent you a DM with the live demo link @{username}! Check your inbox 📬',
      'is_active': false,
      'triggered_count': 31,
    },
  ];

  void _addNewRule(String name, String keyword, String response) {
    setState(() {
      _rules.insert(0, {
        'id': 'rule_${DateTime.now().millisecondsSinceEpoch}',
        'name': name,
        'keyword': keyword.toUpperCase(),
        'trigger_type': 'Keyword Match',
        'response': response,
        'is_active': true,
        'triggered_count': 0,
      });
    });
  }

  void _showCreateModal() {
    final nameController = TextEditingController();
    final keywordController = TextEditingController();
    final responseController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          top: 24,
          left: 24,
          right: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Create New DM Automation Rule',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            AppSpacing.gap16,
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Automation Name',
                hintText: 'e.g. Summer Discount Rule',
                border: OutlineInputBorder(),
              ),
            ),
            AppSpacing.gap12,
            TextField(
              controller: keywordController,
              decoration: const InputDecoration(
                labelText: 'Trigger Keyword / Hashtag',
                hintText: 'e.g. DISCOUNT or #OFFER',
                border: OutlineInputBorder(),
              ),
            ),
            AppSpacing.gap12,
            TextField(
              controller: responseController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Auto-Reply DM Message',
                hintText: 'Hey {username}! Here is your link...',
                border: OutlineInputBorder(),
              ),
            ),
            AppSpacing.gap24,
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (keywordController.text.isNotEmpty && responseController.text.isNotEmpty) {
                    _addNewRule(
                      nameController.text.isEmpty ? 'New DM Rule' : nameController.text,
                      keywordController.text,
                      responseController.text,
                    );
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Automation Rule activated successfully! 🚀')),
                    );
                  }
                },
                icon: const Icon(Icons.bolt_rounded),
                label: const Text('Publish Automation Rule', style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Instagram Automations', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded, color: AppColors.primary, size: 28),
            onPressed: _showCreateModal,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.p20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: AppSpacing.p16,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.bolt_rounded, size: 40, color: Colors.white),
                  AppSpacing.gap16,
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Live Automation Engine',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          'Triggers evaluate instantly when followers DM or comment.',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            AppSpacing.gap24,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Active DM Rules (${_rules.length})',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  onPressed: _showCreateModal,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('New Rule'),
                ),
              ],
            ),
            AppSpacing.gap12,
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _rules.length,
              separatorBuilder: (context, index) => AppSpacing.gap12,
              itemBuilder: (context, index) {
                final rule = _rules[index];
                return Container(
                  padding: AppSpacing.p16,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: rule['is_active'] ? AppColors.primary.withOpacity(0.3) : Colors.transparent,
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
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  rule['keyword'],
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              AppSpacing.gap8,
                              Text(
                                rule['trigger_type'],
                                style: TextStyle(
                                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          Switch(
                            value: rule['is_active'],
                            onChanged: (val) {
                              setState(() {
                                rule['is_active'] = val;
                              });
                            },
                          ),
                        ],
                      ),
                      AppSpacing.gap8,
                      Text(
                        rule['name'],
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      AppSpacing.gap4,
                      Text(
                        rule['response'],
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      AppSpacing.gap12,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.send_rounded, size: 14, color: AppColors.success),
                              const SizedBox(width: 4),
                              Text(
                                '${rule['triggered_count']} DMs Sent',
                                style: const TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 20),
                            onPressed: () {
                              setState(() {
                                _rules.removeAt(index);
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateModal,
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('Add Rule', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
