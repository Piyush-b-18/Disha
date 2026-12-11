import 'dart:convert';

import 'package:disha/l10n/disha_strings.dart';
import 'package:disha/main.dart';
import 'package:disha/screens/ai_guide_screen.dart';
import 'package:disha/screens/learn_screen.dart';
import 'package:disha/screens/login_screen.dart';
import 'package:disha/screens/profile_screen.dart';
import 'package:disha/screens/quiz_screen.dart';
import 'package:disha/screens/result_screen.dart';
import 'package:disha/screens/roadmap_screen.dart';
import 'package:disha/services/disha_ai_service.dart';
import 'package:disha/services/disha_storage.dart';
import 'package:disha/state/disha_app_state.dart';
import 'package:disha/theme/disha_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  testWidgets('Quiz flow selects 2x2 cards and opens Result at 360px', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final appState = DishaAppState();
    var exploredRoadmap = false;

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          textScaler: TextScaler.linear(1.35),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AnimatedBuilder(
            animation: appState,
            builder: (context, _) => QuizScreen(
              appState: appState,
              onExploreRoadmap: () => exploredRoadmap = true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Answer all 4 questions.
    final strings = DishaStrings.of(DishaLanguage.en);
    for (int i = 0; i < strings.quizQuestions.length; i++) {
      final firstOption = strings.quizQuestions[i].options[0].label;
      await tester.ensureVisible(find.text(firstOption));
      await tester.pumpAndSettle();
      await tester.tap(find.text(firstOption));
      await tester.pumpAndSettle();
      final cta = i == strings.quizQuestions.length - 1
          ? strings.quizFinish
          : strings.quizNext;
      await tester.tap(find.text(cta));
      await tester.pumpAndSettle();
    }

    // Should now be on ResultScreen.
    expect(find.byType(ResultScreen), findsOneWidget);
    expect(find.text(strings.resultTitle), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text(strings.resultExploreRoadmap),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(strings.resultExploreRoadmap));
    await tester.pumpAndSettle();
    expect(exploredRoadmap, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Roadmap renders 72px zigzag nodes and completes current step', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final appState = DishaAppState();
    await tester.pumpWidget(
      MediaQuery(
        key: UniqueKey(),
        data: const MediaQueryData(
          size: Size(360, 780),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AnimatedBuilder(
            animation: appState,
            builder: (context, _) => RoadmapScreen(appState: appState),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Your Sunrise Path'), findsOneWidget);
    expect(find.text('2 of 6 steps complete'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Map JEE, CET & Polytechnic'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Map JEE, CET & Polytechnic'));
    await tester.pumpAndSettle();

    // Try wrong answer first -> shows gentle retry hint and keeps button disabled.
    await tester.ensureVisible(find.text('Only History'));
    await tester.tap(find.text('Only History'));
    await tester.pumpAndSettle();
    expect(
      find.text('Not quite — try the other choice to unlock this step.'),
      findsOneWidget,
    );

    // Select correct answer -> enables Complete step (+15 XP).
    await tester.ensureVisible(find.text('Physics, Chem & Maths'));
    await tester.tap(find.text('Physics, Chem & Maths'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Complete step (+15 XP)'));
    await tester.tap(find.text('Complete step (+15 XP)'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('3 of 6 steps complete'),
      -250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('3 of 6 steps complete'), findsOneWidget);
    expect(appState.totalXp, 1255);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Learn filters and marks lessons complete at 360px', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final appState = DishaAppState();
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          textScaler: TextScaler.linear(1.3),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AnimatedBuilder(
            animation: appState,
            builder: (context, _) => LearnScreen(appState: appState),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Inside Clean Energy careers'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Mark complete (+10 XP)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark complete (+10 XP)'));
    await tester.pumpAndSettle();

    expect(appState.isLessonDone('l2'), isTrue);
    expect(appState.totalXp, 1250);

    await tester.scrollUntilVisible(
      find.text('AI-DS, ML, ECE vs CSE explained'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('AI-DS, ML, ECE vs CSE explained'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Mark complete (+10 XP)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark complete (+10 XP)'));
    await tester.pumpAndSettle();

    expect(appState.isLessonDone('l5'), isTrue);
    expect(appState.totalXp, 1260);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Profile updates language and class cleanly at 360px', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final appState = DishaAppState();
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          textScaler: TextScaler.linear(1.35),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AnimatedBuilder(
            animation: appState,
            builder: (context, _) => ProfileScreen(appState: appState),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Class 12'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Class 12'));
    await tester.pumpAndSettle();
    expect(appState.studentClass, 12);

    await tester.scrollUntilVisible(
      find.text(DishaLanguage.mr.nativeName),
      -250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(DishaLanguage.mr.nativeName));
    await tester.pumpAndSettle();
    expect(appState.language, DishaLanguage.mr);
    await tester.scrollUntilVisible(
      find.text('तुमची प्रोफाइल'),
      -250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('तुमची प्रोफाइल'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('3-step Login validates name & 4-digit PIN, and persists data', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final storage = MemoryDishaStorage();

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          disableAnimations: true,
        ),
        child: DishaApp(storage: storage),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);

    // Step 1 empty-name validation error.
    await tester.scrollUntilVisible(
      find.text('Next step'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next step'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your name to continue.'), findsOneWidget);

    // Enter student name and advance to Step 2 (4-digit PIN).
    await tester.scrollUntilVisible(
      find.byType(TextField).first,
      -250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Priya');
    await tester.scrollUntilVisible(
      find.text('Next step'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next step'));
    await tester.pumpAndSettle();

    // Step 2 short-PIN validation error.
    await tester.enterText(find.byType(TextField).first, '12');
    await tester.tap(find.text('Next step'));
    await tester.pumpAndSettle();
    expect(
      find.text('Please enter a valid 4-digit number (0–9).'),
      findsOneWidget,
    );

    // Enter valid 4-digit PIN and advance to Step 3.
    await tester.enterText(find.byType(TextField).first, '4589');
    await tester.tap(find.text('Next step'));
    await tester.pumpAndSettle();

    // Select Class 11 and finish onboarding.
    await tester.scrollUntilVisible(
      find.text('Class 11'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Class 11'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Start my Sunrise Path'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start my Sunrise Path'));
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Priya'), findsOneWidget);
    expect(find.text('Class 11 • Exploring'), findsOneWidget);

    // Simulate app restart with the same storage -> restores Priya directly.
    await tester.pumpWidget(
      MediaQuery(
        key: UniqueKey(),
        data: const MediaQueryData(
          size: Size(360, 780),
          disableAnimations: true,
        ),
        child: DishaApp(storage: storage),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Priya'), findsOneWidget);
    expect(find.text('Class 11 • Exploring'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('DishaAppState verifies returning PIN and restores XP & activities', () {
    final storage = MemoryDishaStorage();
    final firstSession = DishaAppState(storage: storage);
    firstSession.completeLogin(
      name: 'Kiran',
      contact: '9999999999',
      pin: '2468',
      language: DishaLanguage.hi,
      studentClass: 12,
    );
    firstSession.awardXp(25, incrementStep: true, activityTitle: 'Custom step');
    firstSession.logout();

    final restored = DishaAppState(storage: storage);
    expect(restored.isLoggedIn, isFalse);
    expect(restored.isReturningProfile('Kiran'), isTrue);
    expect(restored.verifyPin('0000'), isFalse);
    expect(restored.verifyPin('2468'), isTrue);
    expect(restored.totalXp, 1265);
    expect(restored.activities.length, 2);
  });

  testWidgets('Disha AI Guide responds, awards +5 XP, and logs activity', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final appState = DishaAppState(startLoggedIn: true, initialName: 'Rohan');
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          textScaler: TextScaler.linear(1.25),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AiGuideScreen(appState: appState),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Disha AI Guide'), findsOneWidget);
    await tester.tap(find.text('Best options after Class 10?'));
    await tester.pumpAndSettle();

    expect(appState.totalXp, 1245);
    expect(appState.activities.length, 1);
    expect(appState.activities.first.kind, ActivityKind.ai);
    expect(find.textContaining('Polytechnic / Diploma'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'Adaptive Quiz branches Q2-Q4, Result shows details, and Roadmap switches tracks', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final appState = DishaAppState(startLoggedIn: true);
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AnimatedBuilder(
            animation: appState,
            builder: (context, _) => QuizScreen(
              appState: appState,
              onExploreRoadmap: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Picking Engineering in Q1 opens Engineering follow-up in Q2.
    await tester.tap(find.text('Engineering, AI & Tech'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next question'));
    await tester.pumpAndSettle();
    expect(
      find.text('Which Engineering branch sounds most exciting?'),
      findsOneWidget,
    );
    expect(find.text('AI-DS & Data Science'), findsOneWidget);

    // Going back and picking Doctor in Q1 dynamically branches Q2 to Medical.
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Doctor & Medical Care'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next question'));
    await tester.pumpAndSettle();
    expect(
      find.text('Which part of Medical care interests you most?'),
      findsOneWidget,
    );
    expect(find.text('MBBS Doctor & Clinics'), findsOneWidget);

    const doctorFollowUps = [
      'MBBS Doctor & Clinics',
      'Human body & organs',
      'Ready for NEET + MBBS',
    ];
    for (int i = 0; i < doctorFollowUps.length; i++) {
      await tester.ensureVisible(find.text(doctorFollowUps[i]));
      await tester.pumpAndSettle();
      await tester.tap(find.text(doctorFollowUps[i]));
      await tester.pumpAndSettle();
      await tester.tap(find.text(i == 2 ? 'See my match' : 'Next question'));
      await tester.pumpAndSettle();
    }

    expect(appState.activeTrackIndex, 1);
    expect(find.byType(ResultScreen), findsOneWidget);
    expect(
      find.textContaining('NEET-UG (MBBS/BDS/BAMS)'),
      findsOneWidget,
    );
    expect(find.text('MBBS (Physician & Surgeon)'), findsOneWidget);

    // Roadmap personalizes to Doctor & lets students switch tracks + inspect branches.
    await tester.pumpWidget(
      MediaQuery(
        key: UniqueKey(),
        data: const MediaQueryData(
          size: Size(360, 780),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AnimatedBuilder(
            animation: appState,
            builder: (context, _) => RoadmapScreen(appState: appState),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('🩺 Doctor & Medical'), findsOneWidget);
    expect(find.text('0 of 6 steps complete'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Explore Medical careers'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Explore Medical careers'), findsOneWidget);

    // Scroll back up to switch to NDA & Defence via the horizontal switcher.
    await tester.scrollUntilVisible(
      find.text('🩺 Doctor & Medical'),
      -250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    final switcherScrollable = find.descendant(
      of: find.byKey(const Key('roadmap-track-switcher')),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.text('NDA & Defence'),
      120,
      scrollable: switcherScrollable,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('NDA & Defence'));
    await tester.pumpAndSettle();

    expect(appState.activeTrackIndex, 2);
    expect(find.text('🎖️ NDA & Defence'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Air Force Wing (Flying & Tech)'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Air Force Wing (Flying & Tech)'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Explore the 3 NDA Wings'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Explore the 3 NDA Wings'), findsOneWidget);

    // Scroll back up to switch to Engineering & Tech and tap AI-DS specialization chip.
    await tester.scrollUntilVisible(
      find.text('🎖️ NDA & Defence'),
      -250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Engineering & Tech'),
      -150,
      scrollable: switcherScrollable,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Engineering & Tech'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('AI-DS (AI & Data Science)'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('AI-DS (AI & Data Science)'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(
      find.textContaining('AI Engineer, Data Analyst, Decision Scientist'),
    );
    await tester.pumpAndSettle();
    expect(
      find.textContaining('AI Engineer, Data Analyst, Decision Scientist'),
      findsOneWidget,
    );
    expect(
      find.text('ECE (Electronics & Comm.)'),
      findsWidgets,
    );
    expect(tester.takeException(), isNull);
  });

  test('DishaAiService uses live Gemini reply and falls back gracefully', () async {
    final storage = MemoryDishaStorage();
    final appState = DishaAppState(
      startLoggedIn: true,
      initialName: 'Aarav',
      storage: storage,
    )..setGeminiApiKey('test-key-123');

    final liveClient = MockClient((request) async {
      expect(request.url.queryParameters['key'], 'test-key-123');
      return http.Response(
        jsonEncode({
          'candidates': [
            {
              'content': {
                'parts': [
                  {'text': '• Try a 3-year Polytechnic diploma in Solar Tech.'},
                ],
              },
            },
          ],
        }),
        200,
        headers: const {'content-type': 'application/json; charset=utf-8'},
      );
    });

    final liveService = DishaAiService(httpClient: liveClient);
    final liveReply = await liveService.ask(
      prompt: 'What after Class 10?',
      appState: appState,
      strings: DishaStrings.of(DishaLanguage.en),
      simulateThinking: false,
    );
    expect(liveReply.isLive, isTrue);
    expect(liveReply.usedFallback, isFalse);
    expect(liveReply.text, contains('Polytechnic diploma'));

    final errorClient = MockClient(
      (_) async => http.Response('{"error": "bad key"}', 401),
    );
    final fallbackService = DishaAiService(httpClient: errorClient);
    final fallbackReply = await fallbackService.ask(
      prompt: 'Best options after Class 10?',
      appState: appState,
      strings: DishaStrings.of(DishaLanguage.en),
      simulateThinking: false,
    );
    expect(fallbackReply.isLive, isFalse);
    expect(fallbackReply.usedFallback, isTrue);
    expect(fallbackReply.text, contains('Polytechnic / Diploma'));

    final enStrings = DishaStrings.of(DishaLanguage.en);
    final compareReply = await const DishaAiService().ask(
      prompt: 'Compare AI-DS, ECE, NEET & NDA?',
      appState: appState,
      strings: enStrings,
      simulateThinking: false,
    );
    expect(compareReply.text, contains('AI-DS & ML'));
    expect(compareReply.text, contains('NEET-UG'));

    final ndaReply = await const DishaAiService().ask(
      prompt: 'How do I prepare for NDA SSB?',
      appState: appState,
      strings: enStrings,
      simulateThinking: false,
    );
    expect(ndaReply.text, contains('UPSC NDA'));
    expect(ndaReply.text, contains('Air Force & Naval Wings'));

    final medicalHiReply = await const DishaAiService().ask(
      prompt: 'NEET और MBBS के बारे में बताएँ',
      appState: DishaAppState(
        startLoggedIn: true,
        initialLanguage: DishaLanguage.hi,
      ),
      strings: DishaStrings.of(DishaLanguage.hi),
      simulateThinking: false,
    );
    expect(medicalHiReply.text, contains('NEET-UG'));
    expect(medicalHiReply.text, contains('MBBS/BDS/BAMS'));
  });

  testWidgets('AiGuideScreen saves Gemini API key and shows fallback notice', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final storage = MemoryDishaStorage();
    final appState = DishaAppState(startLoggedIn: true, storage: storage);
    final mockClient = MockClient((_) async => http.Response('err', 500));

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AiGuideScreen(
            appState: appState,
            aiService: DishaAiService(httpClient: mockClient),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Gemini AI key'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, 'AIzaDemoKey99');
    await tester.tap(find.text('Save key'));
    await tester.pumpAndSettle();

    expect(appState.hasGeminiKey, isTrue);
    expect(find.text('Gemini Live'), findsOneWidget);

    await tester.tap(find.text('Best options after Class 10?'));
    await tester.pumpAndSettle();

    expect(
      find.text('Offline guide answered because Gemini could not be reached.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Weekly XP chart renders and updates today XP on Profile', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final appState = DishaAppState(startLoggedIn: true);
    appState.awardXp(35, incrementStep: true, activityTitle: 'Completed step');

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 780),
          textScaler: TextScaler.linear(1.35),
          disableAnimations: true,
        ),
        child: MaterialApp(
          theme: DishaTheme.light(),
          home: AnimatedBuilder(
            animation: appState,
            builder: (context, _) => ProfileScreen(appState: appState),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Weekly XP & rhythm'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Weekly XP & rhythm'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    // Starter today XP (10) + awarded 35 = 45; weekly total = 165 + 45 = 210.
    expect(find.text('45'), findsOneWidget);
    expect(find.text('210'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
