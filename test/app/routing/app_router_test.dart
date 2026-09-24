import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:environment/app/routing/app_routes.dart';
import 'package:environment/app/routing/routes.dart';

void main() {
  testWidgets('unknown routes show a fallback screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/missing-route',
        onGenerateRoute: AppRouter().generateRoute,
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Route not found: /missing-route'), findsOneWidget);
  });

  testWidgets('OTP route rejects missing arguments', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: Routes.otpPage,
        onGenerateRoute: AppRouter().generateRoute,
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Invalid arguments for: ${Routes.otpPage}'), findsOneWidget);
  });
}
