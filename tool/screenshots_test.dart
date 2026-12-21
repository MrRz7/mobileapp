// Render the README from real widgets and the local demo profile.
// Run with flutter test tool/screenshots_test.dart from the app root.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:adaptive_fitness_coach/core/data/user_data_store.dart';
import 'package:adaptive_fitness_coach/core/theme/app_theme.dart';
import 'package:adaptive_fitness_coach/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:adaptive_fitness_coach/features/auth/presentation/pages/sign_in_page.dart';
import 'package:adaptive_fitness_coach/features/profile/presentation/pages/onboarding_page.dart';
import 'package:adaptive_fitness_coach/features/progress/presentation/pages/progress_page.dart';
import 'package:adaptive_fitness_coach/injection_container.dart' as di;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test/support/app_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await di.init();
    await loadAppFonts();
    UserDataStore.setCurrentUser('demo@fitness.com');
  });
  tearDownAll(() => di.sl.reset());

  const screens = <String, Widget>{
    'sign-in': SignInPage(),
    'onboarding': OnboardingPage(),
    'progress': ProgressPage(),
  };
  for (final screen in screens.entries) {
    testWidgets('Render ${screen.key}', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(414, 896);
      addTearDown(tester.view.reset);

      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: BlocProvider(
            create: (_) => di.sl<AuthBloc>(),
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.darkTheme,
              home: screen.value,
            ),
          ),
        ),
      );
      for (var i = 0; i < 24; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        final file = File('docs/screenshots/${screen.key}.png');
        await file.parent.create(recursive: true);
        await file.writeAsBytes(bytes!.buffer.asUint8List());
        image.dispose();
      });
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}
