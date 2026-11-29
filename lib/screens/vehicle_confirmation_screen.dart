import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'home_screen.dart';

class VehicleConfirmationScreen extends StatefulWidget {
  const VehicleConfirmationScreen({
    required this.registrationNumber,
    super.key,
  });

  final String registrationNumber;

  @override
  State<VehicleConfirmationScreen> createState() =>
      _VehicleConfirmationScreenState();
}

class _VehicleConfirmationScreenState extends State<VehicleConfirmationScreen> {
  bool _saving = false;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 22),
          child: Center(
            child: Text('2/2', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    ),
    body: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 30, 32, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Are these details correct?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 42),
            _DetailRow(label: 'Reg', value: widget.registrationNumber),
            const SizedBox(height: 18),
            const _DetailRow(label: 'Make', value: 'Ford Fiesta'),
            const SizedBox(height: 18),
            const _DetailRow(label: 'Colour', value: 'Red'),
            const Spacer(),
            FilledButton(
              onPressed: _saving ? null : _confirm,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: appBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(_saving ? 'Saving...' : 'Confirm'),
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> _confirm() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    setState(() => _saving = true);
    try {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'registrationNumber': widget.registrationNumber,
        'vehicleMake': 'Ford Fiesta',
        'vehicleColour': 'Red',
        'registrationConfirmed': true,
        'onboardingCompleted': false,
        'onboardingStep': 2,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            registrationNumber: widget.registrationNumber,
            vehicleMake: 'Ford Fiesta',
            showOnboarding: true,
          ),
        ),
        (_) => false,
      );
    } on FirebaseException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.message ?? 'Could not save vehicle details.'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          color: const Color(0xFFF5F5F5),
          child: Text.rich(
            TextSpan(
              text: '$label | ',
              children: [
                TextSpan(
                  text: value,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ),
      ),
      const SizedBox(width: 46),
      const Icon(Icons.check_circle_outline, color: Color(0xFF00C853)),
    ],
  );
}
