import 'package:adaptive_fitness_coach/core/config/supabase_config.dart';
import 'package:adaptive_fitness_coach/features/profile/presentation/pages/onboarding_page.dart';
import 'package:adaptive_fitness_coach/injection_container.dart' as di;
import 'package:adaptive_fitness_coach/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    expect(SupabaseConfig.isConfigured, isFalse);
    await di.init();
  });
  tearDown(() => di.sl.reset());

  testWidgets('local sign-in rejects empty fields and opens onboarding',
      (tester) async {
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
