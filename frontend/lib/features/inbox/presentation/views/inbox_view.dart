import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

class InboxView extends StatefulWidget {
  const InboxView({super.key});

  @override
  State<InboxView> createState() => _InboxViewState();
}

class _InboxViewState extends State<InboxView> {
  final List<Map<String, dynamic>> _conversations = [
    {
      'id': 'conv_1',
      'username': 'alex_creator',
      'name': 'Alex Vance',
      'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
      'last_message': 'Can I get the link for the VIP pass?',
      'time': '2m ago',
      'unread': true,
      'status': 'Keyword Matched: VIP',
      'messages': [
        {'text': 'Hey there! I saw your post.', 'is_me': false, 'time': '10:14 AM'},
        {'text': 'Can I get the link for the VIP pass?', 'is_me': false, 'time': '10:15 AM'},
        {'text': 'Welcome to the VIP Club Alex! Tap here to claim your badge: https://instantdm.ai/vip 🎟️', 'is_me': true, 'time': '10:15 AM', 'by_ai': true},
      ],
    },
    {
      'id': 'conv_2',
      'username': 'sarah_design',
      'name': 'Sarah Jenkins',
      'avatar': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150',
      'last_message': 'PRICE',
      'time': '15m ago',
      'unread': true,
      'status': 'Auto-Replied by Gemini AI',
      'messages': [
        {'text': 'PRICE', 'is_me': false, 'time': '09:58 AM'},
        {'text': 'Hey Sarah! Here is our pricing catalog: https://instantdm.ai/pricing 🔥', 'is_me': true, 'time': '09:58 AM', 'by_ai': true},
      ],
    },
    {
      'id': 'conv_3',
      'username': 'tech_lead_jon',
      'name': 'Jonathan Miller',
      'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
      'last_message': 'Thank you! The automation worked instantly.',
      'time': '1h ago',
      'unread': false,
      'status': 'Story Mentioned',
      'messages': [
        {'text': 'Just mentioned InstantDM in my story! @instantdm', 'is_me': false, 'time': '08:30 AM'},
        {'text': 'Thanks for mentioning us Jonathan! Here is a 15% coupon: INSTANT15 🎁', 'is_me': true, 'time': '08:31 AM', 'by_ai': true},
        {'text': 'Thank you! The automation worked instantly.', 'is_me': false, 'time': '08:35 AM'},
      ],
    },
    {
      'id': 'conv_4',
      'username': 'fitness_coach_mora',
      'name': 'Maria Gonzalez',
      'avatar': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=150',
      'last_message': 'How do I connect my Instagram account?',
      'time': '3h ago',
      'unread': false,
      'status': 'Manual Reply Needed',
      'messages': [
        {'text': 'How do I connect my Instagram account?', 'is_me': false, 'time': '07:12 AM'},
      ],
    },
  ];

  Map<String, dynamic>? _activeConversation;
  final _messageController = TextEditingController();

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty || _activeConversation == null) return;
    final text = _messageController.text.trim();
    setState(() {
      (_activeConversation!['messages'] as List).add({
        'text': text,
        'is_me': true,
        'time': 'Just now',
        'by_ai': false,
      });
      _activeConversation!['last_message'] = text;
      _messageController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_activeConversation != null) {
      final messages = _activeConversation!['messages'] as List<dynamic>;

      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () {
              setState(() {
                _activeConversation = null;
              });
            },
          ),
          title: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.primary,
                child: Text(
                  _activeConversation!['name'][0],
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              AppSpacing.gap12,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_activeConversation!['name'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  Text('@${_activeConversation!['username']}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              color: AppColors.primary.withOpacity(0.1),
              child: Text(
                '⚡ Active Status: ${_activeConversation!['status']}',
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: AppSpacing.p16,
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final msg = messages[index];
                  final isMe = msg['is_me'] as bool;
                  final byAi = msg['by_ai'] as bool? ?? false;

                  return Align(
                    alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: isMe
                            ? (byAi ? AppColors.primary : AppColors.secondary)
                            : (isDark ? AppColors.darkSurface : Colors.grey.shade200),
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: Radius.circular(isMe ? 16 : 4),
                          bottomRight: Radius.circular(isMe ? 4 : 16),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (byAi)
                            const Padding(
                              padding: EdgeInsets.only(bottom: 4),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.auto_awesome_rounded, size: 12, color: Colors.white),
                                  SizedBox(width: 4),
                                  Text(
                                    'AI Auto-Reply',
                                    style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          Text(
                            msg['text'],
                            style: TextStyle(
                              color: isMe ? Colors.white : (isDark ? Colors.white : Colors.black87),
                              fontSize: 14,
                            ),
                          ),
                          AppSpacing.gap4,
                          Text(
                            msg['time'],
                            style: TextStyle(
                              color: isMe ? Colors.white70 : Colors.grey,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: AppSpacing.p12,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, -2)),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: const InputDecoration(
                        hintText: 'Type an Instagram DM...',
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
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Instagram Live DM Inbox', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView.separated(
        padding: AppSpacing.p16,
        itemCount: _conversations.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final conv = _conversations[index];

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            leading: CircleAvatar(
              radius: 26,
              backgroundColor: AppColors.primary,
              child: Text(
                conv['name'][0],
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(conv['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(conv['time'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSpacing.gap4,
                Text(
                  conv['last_message'],
                  style: TextStyle(
                    fontSize: 13,
                    color: conv['unread'] ? (isDark ? Colors.white : Colors.black) : Colors.grey,
                    fontWeight: conv['unread'] ? FontWeight.bold : FontWeight.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppSpacing.gap4,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    conv['status'],
                    style: const TextStyle(fontSize: 10, color: AppColors.primary, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            onTap: () {
              setState(() {
                conv['unread'] = false;
                _activeConversation = conv;
              });
            },
          );
        },
      ),
    );
  }
}
