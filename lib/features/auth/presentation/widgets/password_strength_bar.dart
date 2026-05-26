import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';

class PasswordStrengthBar extends StatelessWidget {
  final String password;
  const PasswordStrengthBar({super.key, required this.password});

  static const _colors = [
    Color(0xFFECE6F5),
    Color(0xFFE85A7A),
    Color(0xFFF5A623),
    Color(0xFF6B3DF5),
    Color(0xFF1FAE6B),
  ];
  static const _labels = ['', 'Weak', 'Okay', 'Good', 'Strong'];

  @override
  Widget build(BuildContext context) {
    final strength = Validators.passwordStrength(password);
    final color = _colors[strength];

    return Row(children: [
      Expanded(
        child: Row(
          children: List.generate(4, (i) => Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: i < 3 ? 4 : 0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 4,
                decoration: BoxDecoration(
                  color: i < strength ? color : const Color(0xFFECE6F5),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          )),
        ),
      ),
      const SizedBox(width: 8),
      SizedBox(
        width: 48,
        child: Text(
          strength > 0 ? _labels[strength] : '',
          textAlign: TextAlign.right,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ),
    ]);
  }
}
