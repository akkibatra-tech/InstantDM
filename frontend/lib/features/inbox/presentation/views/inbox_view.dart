import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class InboxView extends StatefulWidget {
  const InboxView({super.key});

  @override
  State<InboxView> createState() => _InboxViewState();
}

class _InboxViewState extends State<InboxView> {
  final _messageController = TextEditingController();
  final _noteController = TextEditingController();
  int _selectedFilterIndex = 0;
  bool _isAiPaused = true;

  final List<String> _filters = ['All', 'Needs Human (1)', 'Open', 'Closed'];

  @override
  void dispose() {
    _messageController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    setState(() {
      _messageController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message dispatched via Meta Graph API.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Unified Reply Desk'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Filter Pills
            SizedBox(
              height: 48,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (context, index) => AppSpacing.gap8,
                itemBuilder: (context, index) {
                  final isSelected = _selectedFilterIndex == index;
                  return ChoiceChip(
                    label: Text(_filters[index]),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.darkTextSecondary,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (val) {
                      setState(() {
                        _selectedFilterIndex = index;
                      });
                    },
                  );
                },
              ),
            ),
            const Divider(height: 1),
            // Inbox Chat Thread List & Timeline Split
            Expanded(
              child: Row(
                children: [
                  // Left: Conversation List
                  Expanded(
                    flex: 2,
                    child: ListView(
                      children: [
                        ListTile(
                          selected: true,
                          selectedTileColor: AppColors.primary.withOpacity(0.1),
                          leading: const CircleAvatar(
                            backgroundColor: AppColors.primary,
                            child: Text('SM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                          title: const Row(
                            children: [
                              Text('sarah_fit', style: TextStyle(fontWeight: FontWeight.bold)),
                              Spacer(),
                              Icon(Icons.push_pin_rounded, size: 14, color: AppColors.primary),
                            ],
                          ),
                          subtitle: const Text(
                            'Can I get a custom coaching plan?',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.error,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text('2', style: TextStyle(color: Colors.white, fontSize: 10)),
                          ),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Colors.teal,
                            child: Text('JD', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                          title: const Text('john_d2c', style: TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: const Text(
                            'Bot: Your 15% coupon code is FIT15',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const VerticalDivider(width: 1),
                  // Right: Chat Timeline & AI Control
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        // Chat Header Info & AI Toggle Switch
                        Container(
                          padding: AppSpacing.p12,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.darkSurface
                              : AppColors.lightCard,
                          child: Row(
                            children: [
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Sarah Miller (@sarah_fit)', style: TextStyle(fontWeight: FontWeight.bold)),
                                  Text('Tag: High Ticket Lead', style: TextStyle(fontSize: 11, color: AppColors.primary)),
                                ],
                              ),
                              const Spacer(),
                              ChoiceChip(
                                label: Text(_isAiPaused ? 'Human Active' : 'AI Active'),
                                selected: _isAiPaused,
                                selectedColor: AppColors.error.withOpacity(0.2),
                                labelStyle: TextStyle(
                                  color: _isAiPaused ? AppColors.error : AppColors.success,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                                onSelected: (val) {
                                  setState(() {
                                    _isAiPaused = !_isAiPaused;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                        // Chat Message Timeline
                        Expanded(
                          child: ListView(
                            padding: AppSpacing.p16,
                            children: [
                              _buildMessageBubble(
                                text: 'Hey! I commented FIT on your Reel.',
                                isMe: false,
                                time: '1:38 PM',
                              ),
                              _buildMessageBubble(
                                text: 'InstantDM Bot: Hey Sarah! Here is your free guide: https://idm.link/fit',
                                isMe: true,
                                isBot: true,
                                time: '1:38 PM',
                              ),
                              _buildMessageBubble(
                                text: 'Can I get a custom coaching plan?',
                                isMe: false,
                                time: '1:40 PM',
                              ),
                            ],
                          ),
                        ),
                        // Reply Input Box
                        Container(
                          padding: AppSpacing.p12,
                          decoration: const BoxDecoration(
                            border: Border(top: BorderSide(color: Colors.grey, width: 0.2)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _messageController,
                                  decoration: const InputDecoration(
                                    hintText: 'Type response or quick reply...',
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.send_rounded, color: AppColors.primary),
                                onPressed: _sendMessage,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageBubble({required String text, required bool isMe, bool isBot = false, required String time}) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: AppSpacing.p12,
        decoration: BoxDecoration(
          color: isMe
              ? (isBot ? AppColors.primary.withOpacity(0.2) : AppColors.primary)
              : AppColors.darkSurface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: TextStyle(
                color: isMe && !isBot ? Colors.white : AppColors.darkTextPrimary,
                fontSize: 14,
              ),
            ),
            AppSpacing.gap4,
            Text(
              time,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
