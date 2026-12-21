import 'package:adaptive_fitness_coach/core/data/user_data_store.dart';
import 'package:adaptive_fitness_coach/core/theme/app_theme.dart';
import 'package:adaptive_fitness_coach/features/progress/presentation/pages/progress_page.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/app_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAppFonts);

  Future<void> pumpProgressPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(414, 896);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.darkTheme, home: const ProgressPage()),
    );
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Signs in as the demo profile and replaces its recent weight history,
  /// restoring both the shared list and the current user after the test.
  List<double> useRecentWeights(List<double> weights) {
    UserDataStore.setCurrentUser('demo@fitness.com');
    final progress = UserDataStore.getCurrentUserProgress()!;
    final saved = List<double>.from(progress.recentWeights);
    progress.recentWeights
      ..clear()
      ..addAll(weights);
    addTearDown(() {
      progress.recentWeights
        ..clear()
        ..addAll(saved);
      UserDataStore.clearCurrentUser();
    });
    return saved;
  }

  testWidgets('empty weight history shows an empty state instead of crashing', (
    tester,
  ) async {
    useRecentWeights(const []);

    await pumpProgressPage(tester);

    expect(tester.takeException(), isNull);
    expect(find.text('Weight Progress'), findsOneWidget);
    expect(find.text('75.0 kg'), findsOneWidget);
    expect(find.text('No weight history yet'), findsOneWidget);
    expect(find.byType(LineChart), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a single weight sample still renders the chart', (tester) async {
    useRecentWeights(const [75.0]);

    await pumpProgressPage(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(LineChart), findsOneWidget);
    expect(find.text('No weight history yet'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('five weight samples still render the chart', (tester) async {
    useRecentWeights(const [74.0, 74.5, 74.8, 75.0, 75.0]);

    await pumpProgressPage(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(LineChart), findsOneWidget);
    expect(find.text('No weight history yet'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
