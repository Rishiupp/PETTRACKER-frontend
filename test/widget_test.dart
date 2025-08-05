// test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pettrack_frontend/presentation/auth/screens/splash_screen.dart';

// Import your router
import 'package:pettrack_frontend/core/router/app_router.dart';

void main() {
  testWidgets('Splash screen shows up', (WidgetTester tester) async {
    // Build a MaterialApp that uses your AppRouter
    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: AppRouter.generateRoute,
        initialRoute: AppRouter.splash,
      ),
    );

    // Let it build
    await tester.pumpAndSettle();

    // Now verify something on your SplashScreen,
    // for example that a logo or title is present:
    expect(find.byType(SplashScreen), findsOneWidget);
  });
}
