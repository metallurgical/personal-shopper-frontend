import 'package:flutter/material.dart';

enum SocialProvider { google, apple }

class SocialButton extends StatelessWidget {
  final SocialProvider provider;
  final VoidCallback? onPressed;

  const SocialButton({super.key, required this.provider, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isApple = provider == SocialProvider.apple;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 56, height: 56,
        decoration: BoxDecoration(
          color: isApple ? const Color(0xFF1A1430) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: isApple ? const Color(0x801A1430) : const Color(0x2E000000),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: isApple
              ? const Icon(Icons.apple, color: Colors.white, size: 24)
              : const Text('G',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF4285F4),
                  )),
        ),
      ),
    );
  }
}
