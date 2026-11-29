import 'package:flutter/material.dart';

import '../services/social_auth_service.dart';
import '../theme/app_colors.dart';
import 'login_screen.dart';
import 'registration_screen.dart';
import 'sign_up_options_screen.dart';
import 'sign_up_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 18),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 42,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 26),
                  const _DriveLogo(),
                  const SizedBox(height: 20),
                  Text(
                    'Welcome to My Drive',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: appInk,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 34),
                  const AspectRatio(
                    aspectRatio: 631 / 512,
                    child: _DriverArtwork(),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'When cars need to talk',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: appInk,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 34),
                  FilledButton(
                    onPressed: () => _showSignUpOptions(context),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: appBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Sign up',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      foregroundColor: appBlue,
                      side: const BorderSide(color: appBlue, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Log in',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'By signing up, you accept our Terms\n& Privacy Policy',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 11,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showSignUpOptions(BuildContext context) async {
    final option = await showModalBottomSheet<SignUpOption>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black26,
      builder: (_) => const SignUpOptionsSheet(),
    );
    if (!context.mounted || option == null) return;

    if (option == SignUpOption.email) {
      await Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const SignUpScreen()));
      return;
    }

    final provider = option == SignUpOption.google ? 'Google' : 'Apple';
    try {
      if (option == SignUpOption.google) {
        await SocialAuthService.signInWithGoogle();
      } else {
        await SocialAuthService.signInWithApple();
      }
      if (!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const RegistrationScreen()),
        (_) => false,
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$provider sign in failed. Check Firebase setup.'),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

class _DriveLogo extends StatelessWidget {
  const _DriveLogo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/carIcon.png',
      width: 52,
      height: 52,
      fit: BoxFit.contain,
      semanticLabel: 'My Drive car logo',
    );
  }
}

class _DriverArtwork extends StatelessWidget {
  const _DriverArtwork();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Image.asset(
        'assets/maskgroup.png',
        fit: BoxFit.cover,
        semanticLabel: 'A smiling driver in a car',
      ),
    );
  }
}
