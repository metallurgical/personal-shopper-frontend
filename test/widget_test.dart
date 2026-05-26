import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:personal_shopper/app.dart';
import 'package:personal_shopper/core/di/injection_container.dart';

void main() {
  testWidgets('App launches without errors', (WidgetTester tester) async {
    configureDependencies();
    await tester.pumpWidget(const PersonalShopperApp());
    // App renders without throwing
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
