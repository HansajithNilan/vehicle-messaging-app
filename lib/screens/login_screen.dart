import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/social_auth_service.dart';
import '../services/user_profile_service.dart';
import '../theme/app_colors.dart';
import 'registration_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text(
          'Log in',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 30, 24, 28),
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: _fieldDecoration('Email'),
                    validator: (value) => value != null && value.contains('@')
                        ? null
                        : 'Enter a valid email',
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _logIn(),
                    decoration: _fieldDecoration('Password').copyWith(
                      suffixIcon: IconButton(
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: const Color(0xFF929292),
                          size: 21,
                        ),
                      ),
                    ),
                    validator: (value) => (value?.length ?? 0) >= 6
                        ? null
                        : 'Use at least 6 characters',
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _forgotPassword,
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(color: Color(0xFF777777)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _isLoading ? null : _logIn,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                backgroundColor: appBlue,
                disabledBackgroundColor: appBlue.withValues(alpha: .55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                _isLoading ? 'Please wait...' : 'Continue',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 28),
            const Row(
              children: [
                Expanded(child: Divider(color: Color(0xFFE0E0E0))),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Text('OR', style: TextStyle(color: Color(0xFF8A8A8A))),
                ),
                Expanded(child: Divider(color: Color(0xFFE0E0E0))),
              ],
            ),
            const SizedBox(height: 28),
            _SocialButton(
              iconPath: 'assets/googleIcon.png',
              label: 'Continue with Google',
              iconWidth: 21,
              onPressed: _isLoading
                  ? null
                  : () => _socialLogin(
                      'Google',
                      SocialAuthService.signInWithGoogle,
                    ),
            ),
            const SizedBox(height: 12),
            _SocialButton(
              iconPath: 'assets/appleIcon.png',
              label: 'Continue with Apple',
              iconWidth: 19,
              onPressed: _isLoading
                  ? null
                  : () => _socialLogin(
                      'Apple',
                      SocialAuthService.signInWithApple,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _fieldDecoration(String label) {
    const border = UnderlineInputBorder(
      borderSide: BorderSide(color: Color(0xFFE0E0E0)),
    );
    return const InputDecoration(
      filled: false,
      border: border,
      enabledBorder: border,
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: appBlue, width: 1.5),
      ),
    ).copyWith(
      labelText: label,
      labelStyle: const TextStyle(
        color: Color(0xFF8A8A8A),
        fontWeight: FontWeight.w600,
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 12),
    );
  }

  Future<void> _logIn() async {
    if (_isLoading || !(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isLoading = true);
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      await UserProfileService.saveUserRecord(credential.user!);
      if (!mounted) return;
      _openRegistrationScreen();
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      _showMessage(
        error.message ?? 'Login failed. Please try again.',
        isError: true,
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _forgotPassword() async {
    final email = _emailController.text.trim();
    if (!email.contains('@')) {
      _showMessage('Enter your email address first.', isError: true);
      return;
    }
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      if (!mounted) return;
      _showMessage('Password reset email sent.');
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      _showMessage(
        error.message ?? 'Could not send the reset email.',
        isError: true,
      );
    }
  }

  Future<void> _socialLogin(
    String provider,
    Future<UserCredential> Function() signIn,
  ) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    try {
      await signIn();
      if (!mounted) return;
      _openRegistrationScreen();
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      _showMessage(error.message ?? '$provider login failed.', isError: true);
    } catch (error) {
      if (!mounted) return;
      _showMessage('$provider login failed. Please try again.', isError: true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red.shade700 : null,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openRegistrationScreen() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const RegistrationScreen()),
      (_) => false,
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.iconPath,
    required this.label,
    required this.iconWidth,
    required this.onPressed,
  });

  final String iconPath;
  final String label;
  final double iconWidth;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        foregroundColor: const Color(0xFF555555),
        side: const BorderSide(color: Color(0xFFE0E0E0)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            iconPath,
            width: iconWidth,
            height: 22,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 14),
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
