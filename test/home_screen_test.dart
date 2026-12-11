import 'package:disha/l10n/disha_strings.dart';
import 'package:disha/main.dart';
import 'package:disha/screens/home_screen.dart';
import 'package:disha/services/disha_storage.dart';
import 'package:disha/theme/disha_theme.dart';
import 'package:disha/widgets/disha_button.dart';
import 'package:disha/widgets/disha_state_views.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Disha theme defines Sunrise Path tokens and fonts', () {
    expect(DishaColors.deepForest, const Color(0xFF06302A));
    expect(DishaColors.forest, const Color(0xFF0B4A3F));
    expect(DishaColors.growthGreen, const Color(0xFF178A5B));
    expect(DishaColors.sunriseOrange, const Color(0xFFFF9A2E));
    expect(DishaColors.softPeach, const Color(0xFFFFE3C2));
    expect(DishaColors.mint, const Color(0xFFD9F7EA));
    expect(DishaColors.lightBackground, const Color(0xFFF7FAF7));
    expect(DishaTypography.headingFamily, 'Baloo2');
    expect(DishaTypography.bodyFamily, 'Mukta');
    expect(DishaSpacing.screenPadding, 20);
    expect(DishaRadius.card, 18);
    expect(DishaRadius.button, 14);
    expect(DishaRadius.bottomSheet, 28);
  });

  testWidgets('Home renders at 360px width with large text and no overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          textScaler: TextScaler.linear(1.45),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: const HomeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Find your direction'), findsOneWidget);
    expect(find.text('1,240'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Continue'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Continue'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Home supports Hindi and Marathi switching at 360px', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      DishaApp(startLoggedIn: true, storage: MemoryDishaStorage()),
    );
    await tester.pump(const Duration(milliseconds: 100));

    // Switch EN -> HI
    await tester.tap(find.text(DishaLanguage.en.nativeName));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('अपनी दिशा खोजें'), findsOneWidget);

    // Switch HI -> MR
    await tester.tap(find.text(DishaLanguage.hi.nativeName));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('तुमची दिशा शोधा'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Tapping Continue awards +10 XP', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(390, 844),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: const HomeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1,240'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Continue'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('Continue')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('1,250'),
      -150,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('1,250')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    expect(find.text('1,250'), findsOneWidget);
  });

  testWidgets('Design system button and state cards render cleanly', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: DishaTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                DishaButton(label: 'Primary', onPressed: () {}),
                const SizedBox(height: 12),
                DishaButton(
                  label: 'Reward',
                  variant: DishaButtonVariant.reward,
                  onPressed: () {},
                ),
                const SizedBox(height: 12),
                const DishaButton(label: 'Disabled', onPressed: null),
                const SizedBox(height: 12),
                DishaButton(
                  label: 'Loading',
                  isLoading: true,
                  onPressed: () {},
                ),
                const SizedBox(height: 12),
                const DishaLoadingCard(),
                const SizedBox(height: 12),
                const DishaEmptyStateCard(
                  title: 'No steps yet',
                  message: 'Start your first exploration.',
                ),
                const SizedBox(height: 12),
                DishaErrorStateCard(
                  title: 'Offline',
                  message: 'Could not refresh right now.',
                  retryLabel: 'Try again',
                  onRetry: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Primary'), findsOneWidget);
    expect(find.text('Reward'), findsOneWidget);
    expect(find.text('Disabled'), findsOneWidget);
    expect(find.text('No steps yet'), findsOneWidget);
    expect(find.text('Offline'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
