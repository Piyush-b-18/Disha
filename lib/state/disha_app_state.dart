import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../l10n/disha_strings.dart';
import '../services/disha_storage.dart';

class CareerMatchScore {
  const CareerMatchScore({
    required this.trackIndex,
    required this.percentage,
  });

  final int trackIndex;
  final int percentage;
}

class DailyXpPoint {
  const DailyXpPoint({
    required this.dayLabel,
    required this.xp,
    required this.isToday,
  });

  final String dayLabel;
  final int xp;
  final bool isToday;
}

enum ActivityKind {
  login,
  step,
  quiz,
  roadmap,
  lesson,
  ai,
  settings,
}

class ActivityEntry {
  const ActivityEntry({
    required this.id,
    required this.kind,
    required this.title,
    required this.xpDelta,
    required this.timestamp,
  });

  final String id;
  final ActivityKind kind;
  final String title;
  final int xpDelta;
  final DateTime timestamp;

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind.name,
        'title': title,
        'xpDelta': xpDelta,
        'timestamp': timestamp.toIso8601String(),
      };

  static ActivityEntry? fromJson(dynamic raw) {
    if (raw is! Map) return null;
    try {
      final kindName = raw['kind'] as String? ?? 'step';
      final kind = ActivityKind.values.firstWhere(
        (k) => k.name == kindName,
        orElse: () => ActivityKind.step,
      );
      return ActivityEntry(
        id: '${raw['id'] ?? ''}',
        kind: kind,
        title: '${raw['title'] ?? ''}',
        xpDelta: (raw['xpDelta'] as num?)?.toInt() ?? 0,
        timestamp: DateTime.tryParse('${raw['timestamp'] ?? ''}') ??
            DateTime.now(),
      );
    } catch (_) {
      return null;
    }
  }
}

/// Shared application state synchronized across Login, Home, Quiz, Result,
/// Roadmap, Learn, Profile, Disha AI, and persistent storage.
class DishaAppState extends ChangeNotifier {
  DishaAppState({
    DishaLanguage initialLanguage = DishaLanguage.en,
    int initialClass = 10,
    bool startLoggedIn = false,
    String initialName = 'Aarav',
    String initialContact = '',
    DishaStorage? storage,
  })  : _language = initialLanguage,
        _studentClass = initialClass,
        _isLoggedIn = startLoggedIn,
        _userName = initialName,
        _userContact = initialContact,
        _storage = storage {
    _seedStreakHistory();
    if (_storage != null) {
      _loadFromStorage();
    }
  }

  static const String _storageKey = 'disha_app_state_v1';

  final DishaStorage? _storage;

  DishaLanguage _language;
  int _studentClass;
  bool _isLoggedIn;
  String _userName;
  String _userContact;
  String _pin = '';
  int _totalXp = 1240;
  final int _streakDays = 7;
  int _stepsDone = 12;
  int _activeTrackIndex = 0;
  final Map<int, int> _roadmapDoneByTrack = {0: 2, 1: 0, 2: 0, 3: 0};
  final Set<String> _completedLessons = {'l1'};
  final List<int?> _quizAnswers = [null, null, null, null];
  final List<ActivityEntry> _activities = [];
  final Map<String, int> _dailyXpHistory = <String, int>{};
  int _xpBurstKey = 0;
  int _confettiBurstKey = 0;
  bool _aiBonusAwarded = false;
  String _geminiApiKey = '';

  DishaLanguage get language => _language;
  int get studentClass => _studentClass;
  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userContact => _userContact;
  bool get hasPin => _pin.length == 4;
  String get geminiApiKey => _geminiApiKey;
  bool get hasGeminiKey => _geminiApiKey.trim().isNotEmpty;
  int get totalXp => _totalXp;
  int get streakDays => _streakDays;
  int get stepsDone => _stepsDone;
  int get activeTrackIndex => _activeTrackIndex;
  int get roadmapDoneCount => _roadmapDoneByTrack[_activeTrackIndex] ?? 0;
  Set<String> get completedLessons => Set.unmodifiable(_completedLessons);
  List<int?> get quizAnswers => List.unmodifiable(_quizAnswers);
  List<ActivityEntry> get activities => List.unmodifiable(_activities);
  int get xpBurstKey => _xpBurstKey;
  int get confettiBurstKey => _confettiBurstKey;
  int get earnedBadgesCount =>
      3 + (roadmapDoneCount >= 4 || _completedLessons.length >= 3 ? 1 : 0);

  bool isReturningProfile(String name) {
    final trimmed = name.trim().toLowerCase();
    return _pin.length == 4 &&
        trimmed.isNotEmpty &&
        _userName.trim().toLowerCase() == trimmed;
  }

  bool verifyPin(String candidatePin) => _pin == candidatePin.trim();

  void completeLogin({
    required String name,
    required String contact,
    required String pin,
    required DishaLanguage language,
    required int studentClass,
  }) {
    final trimmedName = name.trim();
    final effectiveName = trimmedName.isEmpty ? 'Aarav' : trimmedName;
    final returning = isReturningProfile(effectiveName);

    if (!returning) {
      // Fresh profile defaults when switching to a new student name.
      _totalXp = 1240;
      _stepsDone = 12;
      _activeTrackIndex = 0;
      _roadmapDoneByTrack
        ..[0] = 2
        ..[1] = 0
        ..[2] = 0
        ..[3] = 0;
      _completedLessons
        ..clear()
        ..add('l1');
      for (int i = 0; i < _quizAnswers.length; i++) {
        _quizAnswers[i] = null;
      }
      _activities.clear();
      _aiBonusAwarded = false;
      _seedStreakHistory();
    }

    _userName = effectiveName;
    if (contact.trim().isNotEmpty || !returning) {
      _userContact = contact.trim();
    }
    _pin = pin.trim();
    _language = language;
    _studentClass = studentClass;
    _isLoggedIn = true;

    final strings = DishaStrings.of(_language);
    _recordActivity(
      kind: ActivityKind.login,
      title: strings.activitySignedIn(_userName),
      xpDelta: 0,
    );
    _saveToStorage();
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _saveToStorage();
    notifyListeners();
  }

  void resetSavedProfile() {
    _pin = '';
    _userName = 'Aarav';
    _userContact = '';
    _isLoggedIn = false;
    _totalXp = 1240;
    _stepsDone = 12;
    _activeTrackIndex = 0;
    _roadmapDoneByTrack
      ..[0] = 2
      ..[1] = 0
      ..[2] = 0;
    _completedLessons
      ..clear()
      ..add('l1');
    for (int i = 0; i < _quizAnswers.length; i++) {
      _quizAnswers[i] = null;
    }
    _activities.clear();
    _aiBonusAwarded = false;
    _seedStreakHistory();
    _storage?.remove(_storageKey);
    notifyListeners();
  }

  void setLanguage(DishaLanguage next) {
    if (_language == next) return;
    _language = next;
    _recordActivity(
      kind: ActivityKind.settings,
      title: DishaStrings.of(_language).activityChangedLang(next.nativeName),
      xpDelta: 0,
    );
    _saveToStorage();
    notifyListeners();
  }

  void cycleLanguage() {
    const values = DishaLanguage.values;
    final nextIndex = (values.indexOf(_language) + 1) % values.length;
    setLanguage(values[nextIndex]);
  }

  void setStudentClass(int cls) {
    if (_studentClass == cls) return;
    _studentClass = cls;
    _recordActivity(
      kind: ActivityKind.settings,
      title: DishaStrings.of(_language).activityChangedClass(cls),
      xpDelta: 0,
    );
    _saveToStorage();
    notifyListeners();
  }

  void awardXp(
    int amount, {
    bool incrementStep = false,
    bool confetti = true,
    String? activityTitle,
    ActivityKind activityKind = ActivityKind.step,
  }) {
    _totalXp += amount;
    if (amount > 0) {
      _addTodayXp(amount);
    }
    if (incrementStep) {
      _stepsDone += 1;
    }
    _xpBurstKey += 1;
    if (confetti) {
      _confettiBurstKey += 1;
    }
    if (activityTitle != null) {
      _recordActivity(
        kind: activityKind,
        title: activityTitle,
        xpDelta: amount,
      );
    }
    _saveToStorage();
    notifyListeners();
  }

  void setQuizAnswer(int questionIndex, int optionIndex) {
    if (questionIndex < 0 || questionIndex >= _quizAnswers.length) return;
    if (questionIndex == 0 && _quizAnswers[0] != optionIndex) {
      // Clear adaptive follow-ups when changing the primary domain choice.
      for (int i = 1; i < _quizAnswers.length; i++) {
        _quizAnswers[i] = null;
      }
    }
    _quizAnswers[questionIndex] = optionIndex;
    _saveToStorage();
    notifyListeners();
  }

  void selectCareerTrack(int trackIndex) {
    final safe = trackIndex.clamp(0, 3);
    if (_activeTrackIndex == safe) return;
    _activeTrackIndex = safe;
    _saveToStorage();
    notifyListeners();
  }

  void recordQuizCompleted(String topCareerTitle, {int? trackIndex}) {
    if (trackIndex != null) {
      _activeTrackIndex = trackIndex.clamp(0, 3);
    }
    _recordActivity(
      kind: ActivityKind.quiz,
      title: DishaStrings.of(_language).activityCompletedQuiz(topCareerTitle),
      xpDelta: 10,
    );
    _saveToStorage();
    notifyListeners();
  }

  void resetQuiz() {
    for (int i = 0; i < _quizAnswers.length; i++) {
      _quizAnswers[i] = null;
    }
    _saveToStorage();
    notifyListeners();
  }

  void completeRoadmapStep(int stepIndex) {
    final currentDone = roadmapDoneCount;
    if (stepIndex != currentDone || currentDone >= 6) return;
    final strings = DishaStrings.of(_language);
    final stepTitle = strings.roadmapStepsFor(_activeTrackIndex)[stepIndex].title;
    _roadmapDoneByTrack[_activeTrackIndex] = currentDone + 1;
    awardXp(
      15,
      incrementStep: true,
      confetti: true,
      activityKind: ActivityKind.roadmap,
      activityTitle: strings.activityRoadmapStep(stepTitle),
    );
  }

  bool isLessonDone(String lessonId) => _completedLessons.contains(lessonId);

  void completeLesson(String lessonId) {
    if (_completedLessons.contains(lessonId)) return;
    _completedLessons.add(lessonId);
    final strings = DishaStrings.of(_language);
    final lesson = strings.lessons.firstWhere(
      (item) => item.id == lessonId,
      orElse: () => strings.lessons.first,
    );
    awardXp(
      10,
      incrementStep: true,
      confetti: true,
      activityKind: ActivityKind.lesson,
      activityTitle: strings.activityLessonDone(lesson.title),
    );
  }

  void setGeminiApiKey(String key) {
    final trimmed = key.trim();
    if (_geminiApiKey == trimmed) return;
    _geminiApiKey = trimmed;
    _saveToStorage();
    notifyListeners();
  }

  void recordAiQuestion(String questionPreview) {
    final strings = DishaStrings.of(_language);
    final xp = _aiBonusAwarded ? 0 : 5;
    _aiBonusAwarded = true;
    if (xp > 0) {
      _totalXp += xp;
      _addTodayXp(xp);
      _xpBurstKey += 1;
    }
    _recordActivity(
      kind: ActivityKind.ai,
      title: strings.activityAskedAi(questionPreview),
      xpDelta: xp,
    );
    _saveToStorage();
    notifyListeners();
  }

  /// Returns rolling 7-day XP bars ending with today.
  List<DailyXpPoint> weeklyXpPoints(DishaStrings strings) {
    final now = DateTime.now();
    final points = <DailyXpPoint>[];
    for (int offset = 6; offset >= 0; offset--) {
      final day = now.subtract(Duration(days: offset));
      final key = _dayKey(day);
      final weekdayIdx = (day.weekday - 1).clamp(0, 6);
      final label = strings.weekdayShort[weekdayIdx];
      points.add(
        DailyXpPoint(
          dayLabel: offset == 0 ? strings.todayLabel : label,
          xp: _dailyXpHistory[key] ?? 0,
          isToday: offset == 0,
        ),
      );
    }
    return points;
  }

  String _dayKey(DateTime dt) {
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '${dt.year}-$m-$d';
  }

  void _seedStreakHistory() {
    _dailyXpHistory.clear();
    final now = DateTime.now();
    const starterOffsets = [20, 35, 15, 40, 25, 30];
    for (int i = 0; i < starterOffsets.length; i++) {
      final day = now.subtract(Duration(days: 6 - i));
      _dailyXpHistory[_dayKey(day)] = starterOffsets[i];
    }
    _dailyXpHistory[_dayKey(now)] = 10;
  }

  void _addTodayXp(int amount) {
    final key = _dayKey(DateTime.now());
    _dailyXpHistory[key] = (_dailyXpHistory[key] ?? 0) + amount;
  }

  void _recordActivity({
    required ActivityKind kind,
    required String title,
    required int xpDelta,
  }) {
    _activities.insert(
      0,
      ActivityEntry(
        id: '${DateTime.now().microsecondsSinceEpoch}-${_activities.length}',
        kind: kind,
        title: title,
        xpDelta: xpDelta,
        timestamp: DateTime.now(),
      ),
    );
    if (_activities.length > 30) {
      _activities.removeLast();
    }
  }

  void _saveToStorage() {
    final storage = _storage;
    if (storage == null) return;
    try {
      final payload = {
        'language': _language.name,
        'studentClass': _studentClass,
        'isLoggedIn': _isLoggedIn,
        'userName': _userName,
        'userContact': _userContact,
        'pin': _pin,
        'geminiApiKey': _geminiApiKey,
        'totalXp': _totalXp,
        'stepsDone': _stepsDone,
        'activeTrackIndex': _activeTrackIndex,
        'roadmapDoneByTrack': _roadmapDoneByTrack.map(
          (k, v) => MapEntry('$k', v),
        ),
        'completedLessons': _completedLessons.toList(),
        'quizAnswers': _quizAnswers,
        'aiBonusAwarded': _aiBonusAwarded,
        'dailyXpHistory': _dailyXpHistory,
        'activities': _activities.map((a) => a.toJson()).toList(),
      };
      storage.write(_storageKey, jsonEncode(payload));
    } catch (_) {}
  }

  void _loadFromStorage() {
    final raw = _storage?.read(_storageKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return;

      final langName = decoded['language'] as String?;
      if (langName != null) {
        _language = DishaLanguage.values.firstWhere(
          (l) => l.name == langName,
          orElse: () => _language,
        );
      }
      _studentClass =
          (decoded['studentClass'] as num?)?.toInt().clamp(9, 12) ??
              _studentClass;
      _isLoggedIn = decoded['isLoggedIn'] as bool? ?? _isLoggedIn;
      _userName = decoded['userName'] as String? ?? _userName;
      _userContact = decoded['userContact'] as String? ?? _userContact;
      _pin = decoded['pin'] as String? ?? _pin;
      _geminiApiKey = decoded['geminiApiKey'] as String? ?? _geminiApiKey;
      _totalXp = (decoded['totalXp'] as num?)?.toInt() ?? _totalXp;
      _stepsDone = (decoded['stepsDone'] as num?)?.toInt() ?? _stepsDone;
      _activeTrackIndex =
          (decoded['activeTrackIndex'] as num?)?.toInt().clamp(0, 3) ??
              _activeTrackIndex;

      final roadmapMap = decoded['roadmapDoneByTrack'];
      if (roadmapMap is Map) {
        for (final entry in roadmapMap.entries) {
          final k = int.tryParse('${entry.key}');
          final v = (entry.value as num?)?.toInt();
          if (k != null && v != null) {
            _roadmapDoneByTrack[k] = v.clamp(0, 6);
          }
        }
      }

      final lessons = decoded['completedLessons'];
      if (lessons is List) {
        _completedLessons
          ..clear()
          ..addAll(lessons.map((e) => '$e'));
      }

      final answers = decoded['quizAnswers'];
      if (answers is List) {
        for (int i = 0; i < _quizAnswers.length && i < answers.length; i++) {
          _quizAnswers[i] = (answers[i] as num?)?.toInt();
        }
      }

      _aiBonusAwarded = decoded['aiBonusAwarded'] as bool? ?? false;

      final xpHist = decoded['dailyXpHistory'];
      if (xpHist is Map) {
        _dailyXpHistory.clear();
        for (final entry in xpHist.entries) {
          final v = (entry.value as num?)?.toInt();
          if (v != null) {
            _dailyXpHistory['${entry.key}'] = v;
          }
        }
      }

      final activityList = decoded['activities'];
      if (activityList is List) {
        _activities.clear();
        for (final item in activityList) {
          final parsed = ActivityEntry.fromJson(item);
          if (parsed != null) {
            _activities.add(parsed);
          }
        }
      }
    } catch (_) {}
  }

  /// Ranks the 4 career tracks using adaptive follow-up questions.
  List<CareerMatchScore> computeCareerMatches(DishaStrings strings) {
    final counts = <int, int>{0: 0, 1: 0, 2: 0, 3: 0};
    final questions = strings.quizQuestionsFor(_quizAnswers[0]);
    int? primaryTrack;
    for (int q = 0; q < questions.length; q++) {
      final selected = q < _quizAnswers.length ? _quizAnswers[q] : null;
      if (selected != null &&
          selected >= 0 &&
          selected < questions[q].options.length) {
        final track = questions[q].options[selected].trackIndex;
        final weight = q == 0 ? 3 : 1;
        if (q == 0) {
          primaryTrack = track;
        }
        counts[track] = (counts[track] ?? 0) + weight;
      }
    }

    final sortedTracks = [0, 1, 2, 3]
      ..sort((a, b) {
        final cmp = (counts[b] ?? 0).compareTo(counts[a] ?? 0);
        if (cmp != 0) return cmp;
        if (primaryTrack != null) {
          if (a == primaryTrack) return -1;
          if (b == primaryTrack) return 1;
        }
        return a.compareTo(b);
      });

    final topScore = (85 + (counts[sortedTracks[0]] ?? 0) * 2).clamp(86, 97);
    final secondScore = (77 + (counts[sortedTracks[1]] ?? 0) * 2).clamp(78, 89);
    final thirdScore = (71 + (counts[sortedTracks[2]] ?? 0) * 2).clamp(70, 82);
    final fourthScore = (64 + (counts[sortedTracks[3]] ?? 0) * 2).clamp(64, 74);

    return [
      CareerMatchScore(trackIndex: sortedTracks[0], percentage: topScore),
      CareerMatchScore(trackIndex: sortedTracks[1], percentage: secondScore),
      CareerMatchScore(trackIndex: sortedTracks[2], percentage: thirdScore),
      CareerMatchScore(trackIndex: sortedTracks[3], percentage: fourthScore),
    ];
  }
}
