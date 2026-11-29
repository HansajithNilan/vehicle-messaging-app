import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class MessageDetailScreen extends StatefulWidget {
  const MessageDetailScreen({
    required this.registration,
    this.initialReply,
    super.key,
  });

  final String registration;
  final String? initialReply;

  @override
  State<MessageDetailScreen> createState() => _MessageDetailScreenState();
}

class _MessageDetailScreenState extends State<MessageDetailScreen> {
  String? _selectedReply;

  static const _quickReplies = [
    'Custom',
    "I'll be there in 10 mins",
    "I'll be there in 5 mins",
  ];

  @override
  void initState() {
    super.initState();
    _selectedReply = widget.initialReply;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 24, 14, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 44,
                  height: 44,
                ),
                icon: const Icon(Icons.arrow_back, size: 26),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              widget.registration,
              style: const TextStyle(
                color: Color(0xFF3B3B3B),
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 30),
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _MessageBubble(
                  text: "You're blocking me in",
                  backgroundColour: Color(0xFFE9E9E9),
                  textColour: Color(0xFF252525),
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.only(top: 17),
                  child: _MessageBubble(
                    text: "I'll be there in 10 mins",
                    backgroundColour: appBlue,
                    textColour: Colors.white,
                  ),
                ),
              ],
            ),
            const Spacer(),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _quickReplies
                    .map(
                      (reply) => Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: ChoiceChip(
                          label: Text(reply),
                          selected: _selectedReply == reply,
                          onSelected: (_) => setState(() {
                            _selectedReply = reply;
                          }),
                          showCheckmark: false,
                          labelStyle: const TextStyle(
                            color: Color(0xFF303030),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          labelPadding: const EdgeInsets.symmetric(
                            horizontal: 2,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          backgroundColor: const Color(0xFFF0F0F0),
                          selectedColor: const Color(0xFFE0E0E0),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _selectedReply == null ? null : _sendMessage,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(40),
                padding: const EdgeInsets.symmetric(vertical: 10),
                backgroundColor: appBlue,
                disabledBackgroundColor: const Color(0xFFCECECE),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
              child: const Text(
                'Send message',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  void _sendMessage() {
    setState(() => _selectedReply = null);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Message sent')));
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.text,
    required this.backgroundColour,
    required this.textColour,
  });

  final String text;
  final Color backgroundColour;
  final Color textColour;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
    decoration: BoxDecoration(
      color: backgroundColour,
      borderRadius: BorderRadius.circular(3),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: textColour,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
