// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:evently/main.dart';
import 'package:evently/splash/splash_screen.dart';
import 'package:evently/onboarding/onboarding_screen.dart';

void main() {
  testWidgets('Shows splash logo then navigates to onboarding',
      (WidgetTester tester) async {
    await EasyLocalization.ensureInitialized();

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        path: 'assets/lang',
        fallbackLocale: const Locale('en'),
        child: const MyApp(),
      ),
    );

    // Splash shows the centered Evently logo (there may be additional images too).
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Image &&
            w.image is AssetImage &&
            (w.image as AssetImage).assetName == 'assets/images/Evently_logo.png',
      ),
      findsOneWidget,
    );

    // Let the delayed navigation complete (2 seconds in SplashScreen), with a
    // little buffer to avoid flakiness.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Now onboarding screen should be visible.
    expect(find.byType(OnBoardingScreen), findsOneWidget);
    expect(find.byType(PageView), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Image &&
            w.image is AssetImage &&
            (w.image as AssetImage).assetName ==
                'assets/images/onboarding_image1_light.png',
      ),
      findsOneWidget,
    );
  });
}
