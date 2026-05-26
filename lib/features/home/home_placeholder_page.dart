import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/brand_mark.dart';

class HomePlaceholderPage extends StatelessWidget {
  const HomePlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          BrandMark(size: 32),
          SizedBox(height: 16),
          Text(
            'Home — coming next release',
            style: TextStyle(fontSize: 14, color: AppColors.body),
          ),
        ]),
      ),
    );
  }
}
