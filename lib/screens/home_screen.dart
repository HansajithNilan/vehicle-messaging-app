import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../modules/messages/screens/messages_screen.dart';
import '../modules/messages/screens/message_detail_screen.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_navigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.registrationNumber,
    required this.vehicleMake,
    this.showOnboarding = false,
    super.key,
  });

  final String registrationNumber;
  final String vehicleMake;
  final bool showOnboarding;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _registrationController = TextEditingController();
  bool _showMessageOptions = false;

  static const _messageOptions = [
    "You're blocking me in",
    'Your lights are on',
    'There may be an issue with your car',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.showOnboarding) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showOnboarding();
      });
    }
  }

  @override
  void dispose() {
    _registrationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 46, 28, 28),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi, ${widget.registrationNumber}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.vehicleMake,
                          style: const TextStyle(color: Color(0xFF777777)),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF00A522),
                      minimumSize: const Size(0, 38),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: const BorderSide(
                        color: Color(0xFF9B9B9B),
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                    child: const Text(
                      'Set status',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 100),
              const Text(
                'Type in the reg number',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _registrationController,
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9 ]')),
                  LengthLimitingTextInputFormatter(8),
                  _UpperCaseTextFormatter(),
                ],
                style: const TextStyle(
                  color: Color(0xFF3B3B3B),
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                ),
                onChanged: (_) {
                  if (_showMessageOptions) {
                    setState(() => _showMessageOptions = false);
                  }
                },
                onSubmitted: _finishEnteringRegistration,
                decoration: InputDecoration(
                  hintText: 'AB12 CDE',
                  hintStyle: const TextStyle(
                    color: Color(0xFFC7C7C7),
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF5F5F5),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 22,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: !_showMessageOptions
                    ? const SizedBox.shrink()
                    : Padding(
                        key: const ValueKey('message-options'),
                        padding: const EdgeInsets.only(top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              'What would you like to say?',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 10),
                            ..._messageOptions.map(
                              (message) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: OutlinedButton(
                                  onPressed: () => _openConversation(message),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: const Color(0xFF303030),
                                    alignment: Alignment.centerLeft,
                                    minimumSize: const Size.fromHeight(44),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                    side: const BorderSide(
                                      color: Color(0xFFE0E0E0),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                  ),
                                  child: Text(message),
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () => _openConversation('Custom'),
                              style: TextButton.styleFrom(
                                foregroundColor: appBlue,
                                alignment: Alignment.centerLeft,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                              ),
                              child: const Text('Write a custom message'),
                            ),
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    ),
    bottomNavigationBar: AppBottomNavigation(
      selectedItem: AppNavigationItem.home,
      onItemSelected: (item) {
        if (item == AppNavigationItem.messages) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const MessagesScreen()),
          );
        }
      },
    ),
  );

  void _finishEnteringRegistration(String value) {
    if (value.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() => _showMessageOptions = true);
  }

  void _openConversation(String message) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MessageDetailScreen(
          registration: _registrationController.text.trim(),
          initialReply: message,
        ),
      ),
    );
  }

  Future<void> _showOnboarding() => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black26,
    builder: (_) => const _OnboardingSheet(),
  );
}

class _UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}

class _OnboardingSheet extends StatefulWidget {
  const _OnboardingSheet();
  @override
  State<_OnboardingSheet> createState() => _OnboardingSheetState();
}

class _OnboardingSheetState extends State<_OnboardingSheet> {
  final _controller = PageController();
  int _page = 0;

  static const _pages = [
    (
      'When Cars Need to Talk',
      'Enter a registration number to send a quick, polite message — whether you’re blocked in, spotted an issue, or just need to check when they’ll be back. No phone numbers. No awkward confrontations. Just simple communication between drivers when it matters most.',
      Icons.sync_alt_rounded,
    ),
    (
      'Header 1',
      'Enter a registration number to send a quick, polite message — whether you’re blocked in, spotted an issue.',
      Icons.chat_bubble_outline_rounded,
    ),
    (
      'Header 2',
      'Enter a registration number to send a quick, polite message — whether you’re blocked in, spotted an issue.',
      Icons.notifications_none_rounded,
    ),
    (
      'Header 3',
      'Enter a registration number to send a quick, polite message — whether you’re blocked in, spotted an issue.',
      Icons.shield_outlined,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container(
    height: MediaQuery.sizeOf(context).height * .66,
    decoration: const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
    ),
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 12, 28, 22),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton.filledTonal(
                onPressed: _finish,
                icon: const Icon(Icons.close, size: 20),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (value) => setState(() => _page = value),
                itemBuilder: (_, index) {
                  final item = _pages[index];
                  return SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      children: [
                        Container(
                          width: 260,
                          height: 130,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE4F5FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(item.$3, color: appBlue, size: 64),
                        ),
                        const SizedBox(height: 26),
                        Text(
                          item.$1,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          item.$2,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 15, height: 1.35),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            if (_page == 0)
              const SizedBox(height: 7)
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Container(
                    width: 7,
                    height: 7,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index == _page - 1
                          ? const Color(0xFF777777)
                          : const Color(0xFFD4D4D4),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: _next,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: appBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                _page == 0 || _page == _pages.length - 1
                    ? 'Get started'
                    : 'Continue',
              ),
            ),
          ],
        ),
      ),
    ),
  );

  void _next() {
    if (_page == _pages.length - 1) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  void _finish() {
    final user = FirebaseAuth.instance.currentUser;
    Navigator.of(context).pop();
    if (user != null) {
      unawaited(_markOnboardingCompleted(user.uid));
    }
  }

  Future<void> _markOnboardingCompleted(String userId) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).set({
        'onboardingCompleted': true,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } on FirebaseException {
      // The popup is already closed; Firestore can retry on the next session.
    }
  }
}
