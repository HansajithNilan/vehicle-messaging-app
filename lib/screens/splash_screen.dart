import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'home_screen.dart';
import 'registration_screen.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), _openNextScreen);
  }

  Future<void> _openNextScreen() async {
    if (!mounted) return;
    Widget destination = const WelcomeScreen();
    if (Firebase.apps.isNotEmpty) {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        destination = const RegistrationScreen();
        try {
          final snapshot = await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .get();
          if (!snapshot.exists) {
            await FirebaseAuth.instance.signOut();
            destination = const WelcomeScreen();
          }
          final data = snapshot.data();
          if (snapshot.exists && data?['registrationConfirmed'] == true) {
            destination = HomeScreen(
              registrationNumber: data?['registrationNumber'] as String? ?? '',
              vehicleMake: data?['vehicleMake'] as String? ?? '',
              showOnboarding: data?['onboardingCompleted'] != true,
            );
          }
        } on FirebaseException {
          // Keep the signed-in user in the setup flow if Firestore is offline.
        }
      }
    }
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => destination,
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 450),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: appBlue,
      body: SafeArea(child: Center(child: _SplashLogo())),
    );
  }
}

class _SplashLogo extends StatelessWidget {
  const _SplashLogo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/splashScreenCarIcon.png',
      width: 64,
      height: 64,
      fit: BoxFit.contain,
      semanticLabel: 'My Drive splash logo',
    );
  }
}
