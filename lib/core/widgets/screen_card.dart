import 'package:flutter/material.dart';

class ScreenCard extends StatelessWidget {
  final Widget child;
  final double horizontalPadding;

  const ScreenCard({super.key, required this.child, this.horizontalPadding = 28});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x1A1F1245),
            blurRadius: 30,
            offset: Offset(0, -8),
          ),
        ],
      ),
      padding: EdgeInsets.fromLTRB(
        horizontalPadding, 32, horizontalPadding,
        24 + MediaQuery.of(context).padding.bottom,
      ),
      child: child,
    );
  }
}
