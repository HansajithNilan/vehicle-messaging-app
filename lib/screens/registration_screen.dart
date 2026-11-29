import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import 'vehicle_confirmation_screen.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _controller = TextEditingController();
  bool _touched = false;
  bool _saving = false;

  bool get _isValid =>
      RegExp(r'^[A-Z]{2}\d{2}\s?[A-Z]{3}$').hasMatch(_controller.text.trim());

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final valid = _isValid;
    final invalid = _touched && _controller.text.isNotEmpty && !valid;
    final backgroundColor = valid
        ? const Color(0xFFEEFFF2)
        : invalid
        ? const Color(0xFFFFE9E9)
        : const Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 22),
            child: Center(
              child: Text('1/2', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                invalid
                    ? 'Please type in a valid reg number'
                    : 'Type in your reg number',
                style: TextStyle(
                  color: invalid
                      ? const Color(0xFFFF3545)
                      : const Color(0xFF303030),
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _controller,
                autofocus: true,
                textCapitalization: TextCapitalization.characters,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9 ]')),
                  LengthLimitingTextInputFormatter(8),
                ],
                onChanged: (_) => setState(() => _touched = true),
                decoration: InputDecoration(
                  hintText: 'AB12 CDE',
                  hintStyle: const TextStyle(
                    color: Color(0xFFC7C7C7),
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                  ),
                  filled: true,
                  fillColor: backgroundColor,
                  border: _fieldBorder,
                  enabledBorder: _fieldBorder,
                  focusedBorder: _fieldBorder,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 22,
                  ),
                ),
                style: const TextStyle(
                  color: Color(0xFF3B3B3B),
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (valid) ...[
                const SizedBox(height: 16),
                const Text(
                  'Reg number found',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF22AD46),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
              const Spacer(),
              FilledButton(
                onPressed: valid && !_saving ? _continue : null,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: appBlue,
                  disabledBackgroundColor: const Color(0xFFCCCCCC),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(_saving ? 'Saving...' : 'Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static final _fieldBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(6),
    borderSide: BorderSide.none,
  );

  Future<void> _continue() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    setState(() => _saving = true);
    try {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'registrationNumber': _controller.text.trim().toUpperCase(),
        'onboardingStep': 1,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => VehicleConfirmationScreen(
            registrationNumber: _controller.text.trim().toUpperCase(),
          ),
        ),
      );
    } on FirebaseException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.message ?? 'Could not save registration number.'),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
