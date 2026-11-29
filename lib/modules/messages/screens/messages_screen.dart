import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../widgets/app_bottom_navigation.dart';
import 'message_detail_screen.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  static const _messages = [
    _MessagePreview(
      registration: 'YU19 WUE',
      date: '21/04',
      message: "I'll be there in 10 mins",
      badgeColour: Color(0xFFD9F5E6),
    ),
    _MessagePreview(
      registration: 'YU31 DSA',
      date: '23/04',
      message: "I'll be there in 10 mins",
      badgeColour: Color(0xFFDDF3F8),
    ),
    _MessagePreview(
      registration: 'DS21 DDE',
      date: '01/05',
      message: "I'll be there in 10 mins",
      badgeColour: Color(0xFFE7E7E7),
    ),
    _MessagePreview(
      registration: 'AB12 CDE',
      date: '10:41',
      message: "You're blocking me in",
      badgeColour: Color(0xFFE7E7E7),
      isUnread: true,
    ),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 70, 10, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                'Messages',
                style: TextStyle(
                  color: Color(0xFF343434),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              height: 69,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9D9),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const Spacer(),
            Column(
              children: _messages
                  .map(
                    (message) => _MessageRow(
                      message: message,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => MessageDetailScreen(
                            registration: message.registration,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    ),
    bottomNavigationBar: AppBottomNavigation(
      height: 112,
      selectedItem: AppNavigationItem.messages,
      onItemSelected: (item) {
        if (item == AppNavigationItem.home) Navigator.of(context).pop();
      },
    ),
  );
}

class _MessageRow extends StatelessWidget {
  const _MessageRow({required this.message, required this.onTap});

  final _MessagePreview message;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      height: 81,
      padding: const EdgeInsets.fromLTRB(0, 15, 0, 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFECECEC))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
                decoration: BoxDecoration(
                  color: message.badgeColour,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  message.registration,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (message.isUnread) ...[
                const SizedBox(width: 6),
                const CircleAvatar(radius: 3, backgroundColor: appBlue),
              ],
              const Spacer(),
              Text(
                message.date,
                style: const TextStyle(color: Color(0xFF898989), fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            message.message,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: const Color(0xFF202020),
              fontSize: 13,
              fontWeight: message.isUnread ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ],
      ),
    ),
  );
}

class _MessagePreview {
  const _MessagePreview({
    required this.registration,
    required this.date,
    required this.message,
    required this.badgeColour,
    this.isUnread = false,
  });

  final String registration;
  final String date;
  final String message;
  final Color badgeColour;
  final bool isUnread;
}
