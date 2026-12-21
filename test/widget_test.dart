import 'package:adaptive_fitness_coach/core/config/supabase_config.dart';
import 'package:adaptive_fitness_coach/features/profile/presentation/pages/onboarding_page.dart';
import 'package:adaptive_fitness_coach/injection_container.dart' as di;
import 'package:adaptive_fitness_coach/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/app_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAppFonts);
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    expect(SupabaseConfig.isConfigured, isFalse);
    await di.init();
  });
  tearDown(() => di.sl.reset());

  testWidgets('Try the demo opens the sample account without onboarding', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(414, 896);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const AdaptiveFitnessCoachApp());
    for (var i = 0; i < 14; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.tap(find.text('Try the demo'));
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byTooltip('Training'), findsOneWidget);
    expect(find.byType(OnboardingPage), findsNothing);
    await tester.tap(find.byTooltip('Progress'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Your Progress'), findsOneWidget);
    expect(find.text('This month'), findsOneWidget);
    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();
    expect(find.text('This week'), findsOneWidget);
    await tester.tap(find.text('Year'));
    await tester.pumpAndSettle();
    expect(find.text('This year'), findsOneWidget);
    expect(find.text('Workout Activity'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('local sign-in rejects empty fields and opens onboarding', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(440, 960);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const AdaptiveFitnessCoachApp());
    // The logo animates continuously, so pump a fixed number of frames.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Try the demo'), findsOneWidget);
    await tester.tap(find.text('Sign In'));
    await tester.pump();
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'demo@fitness.com');
    await tester.enterText(fields.at(1), 'demo123');
    await tester.tap(find.text('Sign In'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(OnboardingPage), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
