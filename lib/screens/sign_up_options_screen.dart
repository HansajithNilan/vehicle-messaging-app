import 'package:flutter/material.dart';

enum SignUpOption { email, google, apple }

class SignUpOptionsSheet extends StatelessWidget {
  const SignUpOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 14, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton.filledTonal(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, size: 20),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFFF5F5F5),
                    foregroundColor: const Color(0xFF777777),
                    minimumSize: const Size(34, 34),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
              _OptionTile(
                icon: Image.asset(
                  'assets/emailIcon.png',
                  width: 19,
                  height: 15,
                  fit: BoxFit.contain,
                  semanticLabel: 'Email icon',
                ),
                label: 'Continue in with Email',
                onTap: () => Navigator.of(context).pop(SignUpOption.email),
              ),
              _OptionTile(
                icon: Image.asset(
                  'assets/googleIcon.png',
                  width: 19,
                  height: 19,
                  fit: BoxFit.contain,
                  semanticLabel: 'Google logo',
                ),
                label: 'Continue with Google',
                onTap: () => Navigator.of(context).pop(SignUpOption.google),
              ),
              _OptionTile(
                icon: Image.asset(
                  'assets/appleIcon.png',
                  width: 18,
                  height: 21,
                  fit: BoxFit.contain,
                  semanticLabel: 'Apple logo',
                ),
                label: 'Continue with Apple',
                onTap: () => Navigator.of(context).pop(SignUpOption.apple),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      minTileHeight: 50,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
      leading: SizedBox(width: 22, child: Center(child: icon)),
      title: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF5E6065),
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
