import 'disha_career_catalog.dart';

export 'disha_career_catalog.dart' show CareerSpecializationCopy;

/// Supported interface languages for Disha.
enum DishaLanguage {
  en('English', 'EN'),
  hi('हिन्दी', 'हि'),
  mr('मराठी', 'म');

  const DishaLanguage(this.nativeName, this.shortCode);

  final String nativeName;
  final String shortCode;
}

/// Localized copy for all Disha screens (English, Hindi, Marathi).
class DishaStrings {
  const DishaStrings._({
    required this.language,
    required this.brandName,
    required this.greeting,
    required this.greetingFor,
    required this.classExploringTemplate,
    required this.heroHeadline,
    required this.heroSubcopy,
    required this.totalXpLabel,
    required this.xpBadgeLabel,
    required this.streakUnit,
    required this.streakNote,
    required this.stepsDoneLabel,
    required this.badgesLabel,
    required this.statementLine,
    required this.continueSectionTitle,
    required this.continueCardTitle,
    required this.continueCardSubtitle,
    required this.stepProgressLabel,
    required this.continueButton,
    required this.xpRewardChip,
    required this.storiesTitle,
    required this.story1Quote,
    required this.story1Name,
    required this.story1Path,
    required this.story2Quote,
    required this.story2Name,
    required this.story2Path,
    required this.story3Quote,
    required this.story3Name,
    required this.story3Path,
    required this.navHome,
    required this.navQuiz,
    required this.navRoadmap,
    required this.navLearn,
    required this.navProfile,
    // Quiz
    required this.quizTitle,
    required this.quizStepTemplate,
    required this.quizHelper,
    required this.quizNext,
    required this.quizFinish,
    // Result
    required this.resultEyebrow,
    required this.resultTitle,
    required this.resultBestMatchTag,
    required this.resultMatchLabel,
    required this.resultOtherPaths,
    required this.resultExploreRoadmap,
    required this.resultRetakeQuiz,
    required this.exploreFieldsTitle,
    required this.entranceLabel,
    required this.timelineLabel,
    required this.focusLabel,
    required this.rolesLabel,
    required this.viewCareerDetailsLabel,
    required this.tapFieldHint,
    // Roadmap
    required this.roadmapTitle,
    required this.roadmapSubtitle,
    required this.roadmapProgressTemplate,
    required this.roadmapDoneLabel,
    required this.roadmapCurrentLabel,
    required this.roadmapLockedLabel,
    required this.roadmapCompleteStepBtn,
    required this.roadmapSheetLockedMsg,
    required this.roadmapActivitySuccess,
    required this.roadmapActivityRetry,
    // Learn
    required this.learnTitle,
    required this.learnSubtitle,
    required this.learnFilterAll,
    required this.learnFilterPaths,
    required this.learnFilterSkills,
    required this.learnFilterDone,
    required this.learnDurationChip,
    required this.learnMarkDone,
    required this.learnCompletedChip,
    required this.learnEmptyTitle,
    required this.learnEmptyMessage,
    required this.learnShowAllBtn,
    required this.lessons,
    // Profile
    required this.profileTitle,
    required this.profileName,
    required this.profileLevelTitle,
    required this.profileNextLevelHint,
    required this.profileBadgesTitle,
    required this.profileLanguageTitle,
    required this.profileClassTitle,
    required this.classPrefix,
    required this.badgeEarnedLabel,
    required this.badgeLockedLabel,
    required this.badges,
    // Login
    required this.loginWelcomeTitle,
    required this.loginSubtitle,
    required this.loginStepTemplate,
    required this.loginNameLabel,
    required this.loginNameHint,
    required this.loginContactLabel,
    required this.loginContactHint,
    required this.loginNameError,
    required this.loginContinueBtn,
    required this.loginSetupTitle,
    required this.loginStartBtn,
    required this.signOutBtn,
    required this.loginPinCreateTitle,
    required this.loginPinVerifyTitle,
    required this.loginPinLabel,
    required this.loginPinHint,
    required this.loginPinFormatError,
    required this.loginPinMismatchError,
    required this.loginResetPinLink,
    // Activity Tracker
    required this.activityTitle,
    required this.activityEmptyTitle,
    required this.activityEmptyMsg,
    required this.activitySignedIn,
    required this.activityChangedLang,
    required this.activityChangedClass,
    required this.activityCompletedQuiz,
    required this.activityRoadmapStep,
    required this.activityLessonDone,
    required this.activityAskedAi,
    required this.activityContinuePath,
    required this.justNowLabel,
    // AI Guide
    required this.aiCardTitle,
    required this.aiCardSubtitle,
    required this.aiCardButton,
    required this.aiAskAboutPath,
    required this.aiTitle,
    required this.aiGreeting,
    required this.aiInputHint,
    required this.aiThinking,
    required this.aiEmptyError,
    required this.aiQuickPrompts,
    required this.aiLiveBadge,
    required this.aiOfflineBadge,
    required this.aiConnectBtn,
    required this.aiKeySheetTitle,
    required this.aiKeySheetSubtitle,
    required this.aiKeyInputLabel,
    required this.aiKeySaveBtn,
    required this.aiKeyClearBtn,
    required this.aiFallbackNotice,
    required this.weeklyXpTitle,
    required this.weeklyXpSubtitle,
    required this.todayLabel,
    required this.weekdayShort,
  });

  final DishaLanguage language;
  final String brandName;
  final String greeting;
  final String Function(String name) greetingFor;
  final String Function(int cls) classExploringTemplate;
  final String heroHeadline;
  final String heroSubcopy;
  final String totalXpLabel;
  final String xpBadgeLabel;
  final String streakUnit;
  final String streakNote;
  final String stepsDoneLabel;
  final String badgesLabel;
  final String statementLine;
  final String continueSectionTitle;
  final String continueCardTitle;
  final String continueCardSubtitle;
  final String stepProgressLabel;
  final String continueButton;
  final String xpRewardChip;
  final String storiesTitle;
  final String story1Quote;
  final String story1Name;
  final String story1Path;
  final String story2Quote;
  final String story2Name;
  final String story2Path;
  final String story3Quote;
  final String story3Name;
  final String story3Path;
  final String navHome;
  final String navQuiz;
  final String navRoadmap;
  final String navLearn;
  final String navProfile;

  // Quiz
  final String quizTitle;
  final String Function(int current, int total) quizStepTemplate;
  final String quizHelper;
  final String quizNext;
  final String quizFinish;

  List<QuizQuestionCopy> quizQuestionsFor(int? rootChoiceOption) {
    final root = DishaCareerCatalog.rootQuestionFor(language);
    final selectedIdx = (rootChoiceOption != null &&
            rootChoiceOption >= 0 &&
            rootChoiceOption < root.options.length)
        ? root.options[rootChoiceOption].trackIndex
        : 0;
    return [
      root,
      ...DishaCareerCatalog.followUpsFor(language, selectedIdx),
    ];
  }

  List<QuizQuestionCopy> get quizQuestions => quizQuestionsFor(null);

  // Result
  final String resultEyebrow;
  final String resultTitle;
  final String resultBestMatchTag;
  final String resultMatchLabel;
  final String resultOtherPaths;
  final String resultExploreRoadmap;
  final String resultRetakeQuiz;
  final String exploreFieldsTitle;
  final String entranceLabel;
  final String timelineLabel;
  final String focusLabel;
  final String rolesLabel;
  final String viewCareerDetailsLabel;
  final String tapFieldHint;

  List<CareerTrackCopy> get careerTracks =>
      DishaCareerCatalog.tracksFor(language);

  // Roadmap
  final String roadmapTitle;
  final String roadmapSubtitle;
  final String Function(int done, int total) roadmapProgressTemplate;
  final String roadmapDoneLabel;
  final String roadmapCurrentLabel;
  final String roadmapLockedLabel;
  final String roadmapCompleteStepBtn;
  final String roadmapSheetLockedMsg;
  final String roadmapActivitySuccess;
  final String roadmapActivityRetry;

  List<List<RoadmapStepCopy>> get roadmapsByTrack =>
      DishaCareerCatalog.roadmapsFor(language);

  List<RoadmapStepCopy> get roadmapSteps => roadmapsByTrack[0];

  List<RoadmapStepCopy> roadmapStepsFor(int trackIndex) {
    final safe = trackIndex.clamp(0, roadmapsByTrack.length - 1);
    return roadmapsByTrack[safe];
  }

  // Learn
  final String learnTitle;
  final String learnSubtitle;
  final String learnFilterAll;
  final String learnFilterPaths;
  final String learnFilterSkills;
  final String learnFilterDone;
  final String learnDurationChip;
  final String learnMarkDone;
  final String learnCompletedChip;
  final String learnEmptyTitle;
  final String learnEmptyMessage;
  final String learnShowAllBtn;
  final List<LessonCopy> lessons;

  // Profile
  final String profileTitle;
  final String profileName;
  final String profileLevelTitle;
  final String profileNextLevelHint;
  final String profileBadgesTitle;
  final String profileLanguageTitle;
  final String profileClassTitle;
  final String Function(int cls) classPrefix;
  final String badgeEarnedLabel;
  final String badgeLockedLabel;
  final List<BadgeCopy> badges;

  // Login
  final String loginWelcomeTitle;
  final String loginSubtitle;
  final String Function(int step, int total) loginStepTemplate;
  final String loginNameLabel;
  final String loginNameHint;
  final String loginContactLabel;
  final String loginContactHint;
  final String loginNameError;
  final String loginContinueBtn;
  final String loginSetupTitle;
  final String loginStartBtn;
  final String signOutBtn;
  final String loginPinCreateTitle;
  final String loginPinVerifyTitle;
  final String loginPinLabel;
  final String loginPinHint;
  final String loginPinFormatError;
  final String loginPinMismatchError;
  final String loginResetPinLink;

  // Activity Tracker
  final String activityTitle;
  final String activityEmptyTitle;
  final String activityEmptyMsg;
  final String Function(String name) activitySignedIn;
  final String Function(String lang) activityChangedLang;
  final String Function(int cls) activityChangedClass;
  final String Function(String career) activityCompletedQuiz;
  final String Function(String stepTitle) activityRoadmapStep;
  final String Function(String lessonTitle) activityLessonDone;
  final String Function(String preview) activityAskedAi;
  final String activityContinuePath;
  final String justNowLabel;

  // AI Guide
  final String aiCardTitle;
  final String aiCardSubtitle;
  final String aiCardButton;
  final String aiAskAboutPath;
  final String aiTitle;
  final String Function(String name) aiGreeting;
  final String aiInputHint;
  final String aiThinking;
  final String aiEmptyError;
  final List<String> aiQuickPrompts;
  final String aiLiveBadge;
  final String aiOfflineBadge;
  final String aiConnectBtn;
  final String aiKeySheetTitle;
  final String aiKeySheetSubtitle;
  final String aiKeyInputLabel;
  final String aiKeySaveBtn;
  final String aiKeyClearBtn;
  final String aiFallbackNotice;
  final String weeklyXpTitle;
  final String weeklyXpSubtitle;
  final String todayLabel;
  final List<String> weekdayShort;

  static DishaStrings of(DishaLanguage lang) {
    switch (lang) {
      case DishaLanguage.en:
        return _en;
      case DishaLanguage.hi:
        return _hi;
      case DishaLanguage.mr:
        return _mr;
    }
  }

  static final DishaStrings _en = DishaStrings._(
    language: DishaLanguage.en,
    brandName: 'Disha',
    greeting: 'Good morning, Aarav',
    greetingFor: (name) => 'Good morning, $name',
    classExploringTemplate: (cls) => 'Class $cls • Exploring',
    heroHeadline: 'Find your direction',
    heroSubcopy: 'One calm step each day turns curiosity into clarity.',
    totalXpLabel: 'Total XP',
    xpBadgeLabel: 'Sunrise Level 3',
    streakUnit: 'day streak',
    streakNote: 'Steady pace',
    stepsDoneLabel: 'Steps done',
    badgesLabel: 'Badges',
    statementLine: 'Every clear future begins with one honest step forward.',
    continueSectionTitle: 'Continue your path',
    continueCardTitle: 'Interest & Strengths Check',
    continueCardSubtitle: 'Match your favourite subjects with real careers.',
    stepProgressLabel: 'Step 3 of 8 • 2 min left',
    continueButton: 'Continue',
    xpRewardChip: '+10 XP',
    storiesTitle: 'Student journeys',
    story1Quote:
        '“I was confused between coding and electronics. Disha showed me AI-DS, ML, and ECE side by side.”',
    story1Name: 'Priya, Pune',
    story1Path: 'Engineering · AI-DS',
    story2Quote:
        '“Step-by-step NDA prep helped my parents understand Maths, GAT, and the Air Force Wing.”',
    story2Name: 'Rohan, Indore',
    story2Path: 'NDA · Air Force Wing',
    story3Quote:
        '“Two-minute lessons showed how PCB opens MBBS, B.Pharm, and Health Data after Class 12.”',
    story3Name: 'Ananya, Jaipur',
    story3Path: 'Doctor & Medical',
    navHome: 'Home',
    navQuiz: 'Quiz',
    navRoadmap: 'Roadmap',
    navLearn: 'Learn',
    navProfile: 'Profile',
    quizTitle: 'Direction Quiz',
    quizStepTemplate: (current, total) => 'Question $current of $total',
    quizHelper: 'Pick the card that feels most like you.',
    quizNext: 'Next question',
    quizFinish: 'See my match',
    resultEyebrow: 'Your sunrise match',
    resultTitle: 'A clear direction awaits',
    resultBestMatchTag: 'Top match for you',
    resultMatchLabel: 'match',
    resultOtherPaths: 'Strong alternatives',
    resultExploreRoadmap: 'Explore my roadmap',
    resultRetakeQuiz: 'Retake quiz',
    exploreFieldsTitle: 'Explore fields & branches',
    entranceLabel: 'Entrance & path',
    timelineLabel: 'Timeline',
    focusLabel: 'What you do',
    rolesLabel: 'Example roles',
    viewCareerDetailsLabel: 'Career details & branches',
    tapFieldHint: 'Tap any branch to see what it does',
    roadmapTitle: 'Your Sunrise Path',
    roadmapSubtitle: 'Agri-Tech & Product Design',
    roadmapProgressTemplate: (done, total) => '$done of $total steps complete',
    roadmapDoneLabel: 'Done',
    roadmapCurrentLabel: 'Current',
    roadmapLockedLabel: 'Locked',
    roadmapCompleteStepBtn: 'Complete step (+15 XP)',
    roadmapSheetLockedMsg:
        'Finish the current orange step first to unlock this milestone.',
    roadmapActivitySuccess: 'Spot on! Tap below to claim your +15 XP.',
    roadmapActivityRetry: 'Not quite — try the other choice to unlock this step.',
    learnTitle: 'Short lessons',
    learnSubtitle: 'Calm 2-minute guides in plain words.',
    learnFilterAll: 'All',
    learnFilterPaths: 'Paths',
    learnFilterSkills: 'Skills',
    learnFilterDone: 'Completed',
    learnDurationChip: '2 min',
    learnMarkDone: 'Mark complete (+10 XP)',
    learnCompletedChip: 'Done',
    learnEmptyTitle: 'No lessons in this view yet',
    learnEmptyMessage:
        'Tap any 2-minute lesson from All to earn your first learning badge.',
    learnShowAllBtn: 'Show all lessons',
    lessons: const [
      LessonCopy(
        id: 'l1',
        emoji: '🧭',
        category: 'paths',
        title: 'Streams are doors, not cages',
        summary: 'How Commerce, Arts, and Science overlap in modern jobs.',
        takeaways: [
          'Your Class 11 stream does not lock out design or tech skills.',
          'Vocational diplomas offer fast, practical entry after Class 10 or 12.',
          'Combining two interests often creates the strongest career path.',
        ],
      ),
      LessonCopy(
        id: 'l2',
        emoji: '☀️',
        category: 'paths',
        title: 'Inside Clean Energy careers',
        summary: 'Solar technicians, grid planners, and local green startups.',
        takeaways: [
          'India needs thousands of trained solar installers at district level.',
          'Hands-on ITI and Polytechnic routes lead straight to apprenticeships.',
          'Basic maths and safety habits matter more than rote memorisation.',
        ],
      ),
      LessonCopy(
        id: 'l3',
        emoji: '💬',
        category: 'skills',
        title: 'How to talk about choices at home',
        summary: 'Share facts, costs, and timelines calmly with parents.',
        takeaways: [
          'Bring two concrete career options instead of just saying "I am confused".',
          'Show entrance dates, fees, and local college options side by side.',
          'Ask for one small trial workshop before making a big decision.',
        ],
      ),
      LessonCopy(
        id: 'l4',
        emoji: '📐',
        category: 'skills',
        title: 'What product designers actually do',
        summary: 'Listening, sketching, and testing simple tools for users.',
        takeaways: [
          'Good design is about making things easy to use, not fancy art.',
          'Observation in local shops or farms gives the best project ideas.',
          'You can start building a portfolio with a plain notebook.',
        ],
      ),
      LessonCopy(
        id: 'l5',
        emoji: '🤖',
        category: 'paths',
        title: 'AI-DS, ML, ECE vs CSE explained',
        summary: 'Pick the right engineering branch by what you love building.',
        takeaways: [
          'CSE builds apps, cloud software, and cybersecurity tools.',
          'AI-DS & ML work with Python, data patterns, and smart prediction models.',
          'ECE focuses on electronic chips, embedded IoT boards, and 5G networks.',
        ],
      ),
      LessonCopy(
        id: 'l6',
        emoji: '🩺',
        category: 'paths',
        title: 'NEET, MBBS, BDS & Pharma routes',
        summary: 'Calmly compare medical and pharmacy degrees after PCB.',
        takeaways: [
          'MBBS (5.5 yrs) & BDS (5 yrs) admit students through NEET-UG NCERT Prep.',
          'BAMS/BHMS and B.Sc Nursing offer respected patient-care careers.',
          'B.Pharm & Biotech let PCB students build medicines without surgery.',
        ],
      ),
      LessonCopy(
        id: 'l7',
        emoji: '🎖️',
        category: 'skills',
        title: 'Inside NDA Wings & 5-day SSB',
        summary: 'Understand UPSC NDA Maths + GAT, fitness, and Officer clarity.',
        takeaways: [
          'Written exam covers Class 11–12 Maths and GAT (English + GK).',
          'Air Force & Naval Wings require Physics and Maths in Class 12.',
          '5-day SSB looks for honest teamwork, clear speech, and steady calm.',
        ],
      ),
    ],
    profileTitle: 'Your Profile',
    profileName: 'Aarav Kulkarni',
    profileLevelTitle: 'Sunrise Level 3',
    profileNextLevelHint: 'Keep taking calm 2-minute steps each day.',
    profileBadgesTitle: 'Earned badges',
    profileLanguageTitle: 'App language',
    profileClassTitle: 'Current class',
    classPrefix: (cls) => 'Class $cls',
    badgeEarnedLabel: 'Earned',
    badgeLockedLabel: 'Locked',
    badges: const [
      BadgeCopy(emoji: '🌅', title: 'First Dawn', unlocked: true),
      BadgeCopy(emoji: '🔥', title: '7-Day Spark', unlocked: true),
      BadgeCopy(emoji: '🧭', title: 'Curious Mind', unlocked: true),
      BadgeCopy(emoji: '🏔️', title: 'Pathfinder', unlocked: false),
    ],
    loginWelcomeTitle: 'Welcome to Disha',
    loginSubtitle: 'Three tiny steps to personalise and save your Sunrise Path.',
    loginStepTemplate: (step, total) => 'Step $step of $total',
    loginNameLabel: 'Your first name',
    loginNameHint: 'e.g. Aarav or Priya',
    loginContactLabel: 'Phone or email (optional)',
    loginContactHint: 'e.g. 9876543210',
    loginNameError: 'Please enter your name to continue.',
    loginContinueBtn: 'Next step',
    loginSetupTitle: 'Choose your language & class',
    loginStartBtn: 'Start my Sunrise Path',
    signOutBtn: 'Switch student / Sign out',
    loginPinCreateTitle: 'Set a 4-digit PIN to save your progress',
    loginPinVerifyTitle: 'Enter your saved 4-digit PIN to resume',
    loginPinLabel: '4-digit PIN',
    loginPinHint: 'e.g. 1234',
    loginPinFormatError: 'Please enter a valid 4-digit number (0–9).',
    loginPinMismatchError: 'That PIN does not match your saved profile.',
    loginResetPinLink: 'Start fresh with a new profile',
    activityTitle: 'Recent activity',
    activityEmptyTitle: 'No activity recorded yet',
    activityEmptyMsg:
        'Complete a quiz, lesson, roadmap step, or ask Disha AI to see your trail.',
    activitySignedIn: (name) => 'Signed in as $name',
    activityChangedLang: (lang) => 'Switched language to $lang',
    activityChangedClass: (cls) => 'Updated current class to Class $cls',
    activityCompletedQuiz: (career) => 'Finished Quiz • Top match: $career',
    activityRoadmapStep: (stepTitle) => 'Completed step: $stepTitle',
    activityLessonDone: (lessonTitle) => 'Finished lesson: $lessonTitle',
    activityAskedAi: (preview) => 'Asked Disha AI: $preview',
    activityContinuePath: 'Completed daily check-in step',
    justNowLabel: 'Just now',
    aiCardTitle: 'Ask Disha AI Guide',
    aiCardSubtitle:
        'Confused about streams, diplomas, or talking at home? Ask in plain words.',
    aiCardButton: 'Open Disha AI',
    aiAskAboutPath: 'Ask Disha AI about this path',
    aiTitle: 'Disha AI Guide',
    aiGreeting: (name) =>
        'Hi $name! Tell me what is on your mind about subjects, careers, or next steps.',
    aiInputHint: 'Ask about streams, jobs, or colleges...',
    aiThinking: 'Disha AI is thinking...',
    aiEmptyError: 'Please type a question or tap one of the quick ideas above.',
    aiQuickPrompts: const [
      'Best options after Class 10?',
      'Explain my top career match',
      'Compare AI-DS, ECE, NEET & NDA?',
      'How to talk to my parents?',
      'Free skills I can start today',
    ],
    aiLiveBadge: 'Gemini Live',
    aiOfflineBadge: 'Offline Guide',
    aiConnectBtn: 'Gemini AI key',
    aiKeySheetTitle: 'Connect Live Gemini AI',
    aiKeySheetSubtitle:
        'Paste a Google Gemini API key to enable live AI replies. Disha automatically falls back to the built-in guide when offline.',
    aiKeyInputLabel: 'Gemini API key',
    aiKeySaveBtn: 'Save key',
    aiKeyClearBtn: 'Use offline guide only',
    aiFallbackNotice:
        'Offline guide answered because Gemini could not be reached.',
    weeklyXpTitle: 'Weekly XP & rhythm',
    weeklyXpSubtitle: 'Last 7 days • Today highlighted in orange',
    todayLabel: 'Today',
    weekdayShort: const ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
  );

  static final DishaStrings _hi = DishaStrings._(
    language: DishaLanguage.hi,
    brandName: 'दिशा',
    greeting: 'सुप्रभात, आरव',
    greetingFor: (name) => 'सुप्रभात, $name',
    classExploringTemplate: (cls) => 'कक्षा $cls • खोज जारी',
    heroHeadline: 'अपनी दिशा खोजें',
    heroSubcopy: 'हर दिन का एक शांत कदम जिज्ञासा को स्पष्टता में बदलता है।',
    totalXpLabel: 'कुल XP',
    xpBadgeLabel: 'सूर्योदय स्तर 3',
    streakUnit: 'दिन की स्ट्रीक',
    streakNote: 'निरंतर गति',
    stepsDoneLabel: 'पूरे कदम',
    badgesLabel: 'बैज',
    statementLine: 'हर स्पष्ट भविष्य एक ईमानदार कदम के साथ शुरू होता है।',
    continueSectionTitle: 'अपनी राह जारी रखें',
    continueCardTitle: 'रुचि और ताकत की पहचान',
    continueCardSubtitle: 'अपने पसंदीदा विषयों को सही करियर से जोड़ें।',
    stepProgressLabel: 'कदम 3 / 8 • 2 मिनट बाकी',
    continueButton: 'जारी रखें',
    xpRewardChip: '+10 XP',
    storiesTitle: 'विद्यार्थियों की कहानियाँ',
    story1Quote:
        '“कोडिंग और इलेक्ट्रॉनिक्स में उलझन थी। दिशा ने AI-DS, ML और ECE साफ समझाया।”',
    story1Name: 'प्रिया, पुणे',
    story1Path: 'इंजीनियरिंग · AI-DS',
    story2Quote:
        '“कदम-दर-कदम NDA रोडमैप से मेरे माता-पिता गणित, GAT और वायु सेना विंग समझ पाए।”',
    story2Name: 'रोहन, इंदौर',
    story2Path: 'NDA · वायु सेना विंग',
    story3Quote:
        '“दो मिनट के पाठों ने दिखाया कि PCB से MBBS, B.Pharm और हेल्थ डेटा सब खुले हैं।”',
    story3Name: 'अनन्या, जयपुर',
    story3Path: 'डॉक्टर और मेडिकल',
    navHome: 'होम',
    navQuiz: 'क्विज़',
    navRoadmap: 'राह',
    navLearn: 'सीखें',
    navProfile: 'प्रोफ़ाइल',
    quizTitle: 'दिशा क्विज़',
    quizStepTemplate: (current, total) => 'प्रश्न $current / $total',
    quizHelper: 'वह कार्ड चुनें जो आपसे सबसे ज़्यादा मेल खाता हो।',
    quizNext: 'अगला प्रश्न',
    quizFinish: 'मेरा मिलान देखें',
    resultEyebrow: 'आपका सूर्योदय मिलान',
    resultTitle: 'एक स्पष्ट राह तैयार है',
    resultBestMatchTag: 'सर्वोत्तम मिलान',
    resultMatchLabel: 'मिलान',
    resultOtherPaths: 'मजबूत विकल्प',
    resultExploreRoadmap: 'मेरा रोडमैप देखें',
    resultRetakeQuiz: 'क्विज़ फिर से दें',
    exploreFieldsTitle: 'प्रमुख क्षेत्र और शाखाएँ देखें',
    entranceLabel: 'प्रवेश परीक्षा और रास्ता',
    timelineLabel: 'अवधि',
    focusLabel: 'आप क्या करेंगे',
    rolesLabel: 'प्रमुख पद',
    viewCareerDetailsLabel: 'करियर विवरण और शाखाएँ',
    tapFieldHint: 'विस्तार से जानने के लिए किसी भी शाखा पर टैप करें',
    roadmapTitle: 'आपकी सूर्योदय राह',
    roadmapSubtitle: 'एग्री-टेक और प्रोडक्ट डिज़ाइन',
    roadmapProgressTemplate: (done, total) => '$done / $total कदम पूरे',
    roadmapDoneLabel: 'पूरा',
    roadmapCurrentLabel: 'वर्तमान',
    roadmapLockedLabel: 'लॉक',
    roadmapCompleteStepBtn: 'कदम पूरा करें (+15 XP)',
    roadmapSheetLockedMsg: 'इसे अनलॉक करने के लिए पहले वर्तमान नारंगी कदम पूरा करें।',
    roadmapActivitySuccess: 'बिल्कुल सही! +15 XP पाने के लिए नीचे टैप करें।',
    roadmapActivityRetry: 'लगभग सही — यह कदम खोलने के लिए दूसरा विकल्प चुनें।',
    learnTitle: 'छोटे पाठ',
    learnSubtitle: 'सरल भाषा में 2 मिनट की मार्गदर्शिका।',
    learnFilterAll: 'सभी',
    learnFilterPaths: 'रास्ते',
    learnFilterSkills: 'कौशल',
    learnFilterDone: 'पूरे हुए',
    learnDurationChip: '2 मिनट',
    learnMarkDone: 'पूरा चिह्नित करें (+10 XP)',
    learnCompletedChip: 'पूरा',
    learnEmptyTitle: 'इस श्रेणी में अभी कोई पाठ नहीं',
    learnEmptyMessage: 'पहला बैज पाने के लिए "सभी" में से कोई भी 2 मिनट का पाठ चुनें।',
    learnShowAllBtn: 'सभी पाठ दिखाएँ',
    lessons: const [
      LessonCopy(
        id: 'l1',
        emoji: '🧭',
        category: 'paths',
        title: 'स्ट्रीम दरवाज़े हैं, पिंजरा नहीं',
        summary: 'आधुनिक नौकरियों में कॉमर्स, आर्ट्स और साइंस कैसे मिलते हैं।',
        takeaways: [
          'कक्षा 11 की स्ट्रीम डिज़ाइन या टेक कौशल का रास्ता बंद नहीं करती।',
          'वोकेशनल डिप्लोमा 10वीं या 12वीं के बाद तेज़ व्यावहारिक शुरुआत देते हैं।',
          'दो रुचियों का मेल अक्सर सबसे मजबूत करियर बनाता है।',
        ],
      ),
      LessonCopy(
        id: 'l2',
        emoji: '☀️',
        category: 'paths',
        title: 'क्लीन एनर्जी करियर के भीतर',
        summary: 'सोलर तकनीशियन, ग्रिड प्लानर और स्थानीय ग्रीन स्टार्टअप।',
        takeaways: [
          'ज़िला स्तर पर प्रशिक्षित सोलर तकनीशियनों की बड़ी जरूरत है।',
          'ITI और पॉलिटेक्निक से सीधे अप्रेंटिसशिप के अवसर मिलते हैं।',
          'बुनियादी गणित और सुरक्षा अभ्यास रटने से ज़्यादा काम आते हैं।',
        ],
      ),
      LessonCopy(
        id: 'l3',
        emoji: '💬',
        category: 'skills',
        title: 'घर पर करियर की बात कैसे करें',
        summary: 'माता-पिता के साथ तथ्य, खर्च और समय शांत भाव से साझा करें।',
        takeaways: [
          'केवल उलझन बताने के बजाय दो ठोस विकल्प लेकर जाएँ।',
          'प्रवेश तिथियाँ, फीस और नज़दीकी कॉलेज एक साथ दिखाएँ।',
          'बड़े निर्णय से पहले एक छोटे वर्कशॉप का समय माँगें।',
        ],
      ),
      LessonCopy(
        id: 'l4',
        emoji: '📐',
        category: 'skills',
        title: 'प्रोडक्ट डिज़ाइनर असल में क्या करते हैं',
        summary: 'लोगों की बात सुनना, स्केच बनाना और सरल टूल परखना।',
        takeaways: [
          'अच्छा डिज़ाइन चीज़ों को आसान बनाने के बारे में है, दिखावे के नहीं।',
          'स्थानीय दुकानों या खेतों को देखने से सबसे अच्छे विचार मिलते हैं।',
          'आप सादी नोटबुक से अपना पोर्टफोलियो शुरू कर सकते हैं।',
        ],
      ),
      LessonCopy(
        id: 'l5',
        emoji: '🤖',
        category: 'paths',
        title: 'AI-DS, ML, ECE बनाम CSE समझें',
        summary: 'आपको क्या बनाना पसंद है, उसके अनुसार इंजीनियरिंग शाखा चुनें।',
        takeaways: [
          'CSE मोबाइल ऐप्स, क्लाउड सॉफ्टवेयर और साइबर सुरक्षा बनाता है।',
          'AI-DS व ML डेटा पैटर्न, पायथन और स्मार्ट प्रेडिक्शन मॉडल पर काम करते हैं।',
          'ECE माइक्रोचिप्स, IoT सेंसर बोर्ड और 5G नेटवर्क पर केंद्रित है।',
        ],
      ),
      LessonCopy(
        id: 'l6',
        emoji: '🩺',
        category: 'paths',
        title: 'NEET, MBBS, BDS और फार्मा रास्ते',
        summary: '12वीं PCB के बाद मेडिकल और फार्मेसी डिग्रियों की शांत तुलना करें।',
        takeaways: [
          'NEET-UG (NCERT जीवविज्ञान व रसायन) से MBBS, BDS व BAMS में प्रवेश मिलता है।',
          'B.Sc नर्सिंग और संबद्ध स्वास्थ्य सेवाएँ अस्पताल नेतृत्व देती हैं।',
          'B.Pharm व बायोटेक दवा अनुसंधान और क्लिनिकल परीक्षणों का रास्ता खोलते हैं।',
        ],
      ),
      LessonCopy(
        id: 'l7',
        emoji: '🎖️',
        category: 'skills',
        title: 'NDA विंग और 5-दिन का SSB समझें',
        summary: 'UPSC NDA गणित + GAT परीक्षा, फिटनेस और स्पष्ट संवाद जानें।',
        takeaways: [
          'लिखित परीक्षा में कक्षा 11–12 गणित और GAT (अंग्रेजी + सामान्य ज्ञान) होता है।',
          'वायु सेना व नौसेना विंग के लिए 12वीं में भौतिकी व गणित आवश्यक है।',
          '5-दिन का SSB ईमानदार टीमवर्क, स्पष्ट संवाद और शांत सोच देखता है।',
        ],
      ),
    ],
    profileTitle: 'आपकी प्रोफ़ाइल',
    profileName: 'आरव कुलकर्णी',
    profileLevelTitle: 'सूर्योदय स्तर 3',
    profileNextLevelHint: 'हर दिन छोटे 2-मिनट के कदम बढ़ाते रहें।',
    profileBadgesTitle: 'अर्जित बैज',
    profileLanguageTitle: 'ऐप की भाषा',
    profileClassTitle: 'वर्तमान कक्षा',
    classPrefix: (cls) => 'कक्षा $cls',
    badgeEarnedLabel: 'प्राप्त',
    badgeLockedLabel: 'लॉक',
    badges: const [
      BadgeCopy(emoji: '🌅', title: 'पहली किरण', unlocked: true),
      BadgeCopy(emoji: '🔥', title: '7-दिन चिंगारी', unlocked: true),
      BadgeCopy(emoji: '🧭', title: 'जिज्ञासु मन', unlocked: true),
      BadgeCopy(emoji: '🏔️', title: 'राहगीर', unlocked: false),
    ],
    loginWelcomeTitle: 'दिशा में आपका स्वागत है',
    loginSubtitle: 'अपनी सूर्योदय राह शुरू और सेव करने के लिए तीन छोटे कदम।',
    loginStepTemplate: (step, total) => 'कदम $step / $total',
    loginNameLabel: 'आपका नाम',
    loginNameHint: 'जैसे: आरव या प्रिया',
    loginContactLabel: 'फ़ोन या ईमेल (वैकल्पिक)',
    loginContactHint: 'जैसे: 9876543210',
    loginNameError: 'आगे बढ़ने के लिए कृपया अपना नाम लिखें।',
    loginContinueBtn: 'अगला कदम',
    loginSetupTitle: 'अपनी भाषा और कक्षा चुनें',
    loginStartBtn: 'मेरी सूर्योदय राह शुरू करें',
    signOutBtn: 'विद्यार्थी बदलें / साइन आउट',
    loginPinCreateTitle: 'प्रगति सेव करने के लिए 4-अंकों का पिन बनाएं',
    loginPinVerifyTitle: 'जारी रखने के लिए अपना 4-अंकों का पिन डालें',
    loginPinLabel: '4-अंकों का पिन',
    loginPinHint: 'जैसे: 1234',
    loginPinFormatError: 'कृपया 4 अंकों की सही संख्या (0–9) लिखें।',
    loginPinMismatchError: 'यह पिन आपकी सेव की गई प्रोफ़ाइल से मेल नहीं खाता।',
    loginResetPinLink: 'नई प्रोफ़ाइल के साथ नए सिरे से शुरू करें',
    activityTitle: 'हाल की गतिविधि',
    activityEmptyTitle: 'अभी कोई गतिविधि दर्ज नहीं है',
    activityEmptyMsg:
        'अपनी प्रगति देखने के लिए क्विज़, पाठ, रोडमैप कदम या दिशा AI का उपयोग करें।',
    activitySignedIn: (name) => '$name के रूप में साइन इन किया',
    activityChangedLang: (lang) => 'भाषा बदलकर $lang की',
    activityChangedClass: (cls) => 'वर्तमान कक्षा बदलकर कक्षा $cls की',
    activityCompletedQuiz: (career) => 'क्विज़ पूरा • प्रमुख मिलान: $career',
    activityRoadmapStep: (stepTitle) => 'कदम पूरा किया: $stepTitle',
    activityLessonDone: (lessonTitle) => 'पाठ पूरा किया: $lessonTitle',
    activityAskedAi: (preview) => 'दिशा AI से पूछा: $preview',
    activityContinuePath: 'दैनिक चेक-इन कदम पूरा किया',
    justNowLabel: 'अभी',
    aiCardTitle: 'दिशा AI गाइड से पूछें',
    aiCardSubtitle:
        'स्ट्रीम, डिप्लोमा या घर पर बात करने को लेकर उलझन है? सरल शब्दों में पूछें।',
    aiCardButton: 'दिशा AI खोलें',
    aiAskAboutPath: 'इस राह के बारे में दिशा AI से पूछें',
    aiTitle: 'दिशा AI गाइड',
    aiGreeting: (name) =>
        'नमस्ते $name! विषयों, करियर या अगले कदमों के बारे में मन की बात पूछें।',
    aiInputHint: 'स्ट्रीम, नौकरी या कॉलेज के बारे में पूछें...',
    aiThinking: 'दिशा AI सोच रहा है...',
    aiEmptyError: 'कृपया कोई प्रश्न लिखें या ऊपर दिए गए सुझाव चुनें।',
    aiQuickPrompts: const [
      'कक्षा 10 के बाद अच्छे विकल्प?',
      'मेरा प्रमुख करियर मिलान समझाएँ',
      'AI-DS, ECE, NEET और NDA की तुलना करें',
      'माता-पिता से बात कैसे करूँ?',
      'आज से शुरू करने लायक मुफ्त कौशल',
    ],
    aiLiveBadge: 'Gemini लाइव',
    aiOfflineBadge: 'ऑफ़लाइन गाइड',
    aiConnectBtn: 'Gemini कुंजी',
    aiKeySheetTitle: 'लाइव Gemini AI जोड़ें',
    aiKeySheetSubtitle:
        'लाइव AI उत्तरों के लिए Google Gemini API कुंजी डालें। इंटरनेट न होने पर दिशा अपने-आप ऑफ़लाइन गाइड का उपयोग करेगा।',
    aiKeyInputLabel: 'Gemini API कुंजी',
    aiKeySaveBtn: 'कुंजी सेव करें',
    aiKeyClearBtn: 'केवल ऑफ़लाइन गाइड उपयोग करें',
    aiFallbackNotice:
        'Gemini से संपर्क न होने के कारण ऑफ़लाइन गाइड ने उत्तर दिया।',
    weeklyXpTitle: 'साप्ताहिक XP और गति',
    weeklyXpSubtitle: 'पिछले 7 दिन • आज नारंगी रंग में',
    todayLabel: 'आज',
    weekdayShort: const ['सो', 'मं', 'बु', 'गु', 'शु', 'श', 'र'],
  );

  static final DishaStrings _mr = DishaStrings._(
    language: DishaLanguage.mr,
    brandName: 'दिशा',
    greeting: 'सुप्रभात, आरव',
    greetingFor: (name) => 'सुप्रभात, $name',
    classExploringTemplate: (cls) => 'इयत्ता $cls वी • शोध सुरू',
    heroHeadline: 'तुमची दिशा शोधा',
    heroSubcopy: 'दररोजचे एक शांत पाऊल कुतूहलाचे रूपांतर स्पष्टतेत करते.',
    totalXpLabel: 'एकूण XP',
    xpBadgeLabel: 'सूर्योदय टप्पा 3',
    streakUnit: 'दिवसांची साखळी',
    streakNote: 'सातत्यपूर्ण वेग',
    stepsDoneLabel: 'पूर्ण पावले',
    badgesLabel: 'बॅजेस',
    statementLine: 'प्रत्येक स्पष्ट भविष्य एका प्रामाणिक पावलाने सुरू होते.',
    continueSectionTitle: 'तुमचा प्रवास पुढे न्या',
    continueCardTitle: 'आवड आणि क्षमतांची ओळख',
    continueCardSubtitle: 'तुमच्या आवडत्या विषयांची योग्य करिअरशी जोड लावा.',
    stepProgressLabel: 'पाऊल 3 / 8 • 2 मिनिटे बाकी',
    continueButton: 'पुढे चला',
    xpRewardChip: '+10 XP',
    storiesTitle: 'विद्यार्थ्यांचे अनुभव',
    story1Quote:
        '“कोडिंग आणि इलेक्ट्रॉनिक्सबद्दल गोंधळ होता. दिशाने AI-DS, ML आणि ECE स्पष्ट समजावले.”',
    story1Name: 'प्रिया, पुणे',
    story1Path: 'अभियांत्रिकी · AI-DS',
    story2Quote:
        '“पायरी-पायरीने NDA रोडमॅप पाहिल्यावर पालकांना गणित, GAT आणि वायुसेना विंग समजली.”',
    story2Name: 'रोहन, इंदूर',
    story2Path: 'NDA · वायुसेना विंग',
    story3Quote:
        '“दोन मिनिटांच्या धड्यांमुळे PCB नंतर MBBS, B.Pharm आणि हेल्थ डेटा मार्ग सोपे वाटले.”',
    story3Name: 'अनन्या, जयपूर',
    story3Path: 'डॉक्टर आणि वैद्यकीय',
    navHome: 'होम',
    navQuiz: 'प्रश्नमंजुषा',
    navRoadmap: 'मार्ग',
    navLearn: 'शिका',
    navProfile: 'प्रोफाइल',
    quizTitle: 'दिशा प्रश्नमंजुषा',
    quizStepTemplate: (current, total) => 'प्रश्न $current / $total',
    quizHelper: 'तुमच्याशी सर्वात जास्त जुळणारे कार्ड निवडा.',
    quizNext: 'पुढील प्रश्न',
    quizFinish: 'माझा जुळणारा मार्ग पहा',
    resultEyebrow: 'तुमचा सूर्योदय जुळणावळ',
    resultTitle: 'स्पष्ट दिशा समोर आहे',
    resultBestMatchTag: 'सर्वोत्तम जुळणारा पर्याय',
    resultMatchLabel: 'जुळणूक',
    resultOtherPaths: 'मजबूत पर्याय',
    resultExploreRoadmap: 'माझा मार्ग पहा',
    resultRetakeQuiz: 'पुन्हा प्रश्नमंजुषा द्या',
    exploreFieldsTitle: 'प्रमुख क्षेत्रे आणि शाखा पहा',
    entranceLabel: 'प्रवेश परीक्षा व मार्ग',
    timelineLabel: 'कालावधी',
    focusLabel: 'तुम्ही काय कराल',
    rolesLabel: 'करिअर पदे',
    viewCareerDetailsLabel: 'करिअर तपशील आणि शाखा',
    tapFieldHint: 'माहिती पाहण्यासाठी कोणत्याही शाखेवर टॅप करा',
    roadmapTitle: 'तुमचा सूर्योदय मार्ग',
    roadmapSubtitle: 'अ‍ॅग्री-टेक आणि प्रॉडक्ट डिझाइन',
    roadmapProgressTemplate: (done, total) => '$done / $total पावले पूर्ण',
    roadmapDoneLabel: 'पूर्ण',
    roadmapCurrentLabel: 'सध्याचे',
    roadmapLockedLabel: 'लॉक',
    roadmapCompleteStepBtn: 'पाऊल पूर्ण करा (+15 XP)',
    roadmapSheetLockedMsg: 'हे पाऊल उघडण्यासाठी आधी सध्याचे केशरी पाऊल पूर्ण करा.',
    roadmapActivitySuccess: 'छान उत्तर! +15 XP मिळवण्यासाठी खाली टॅप करा.',
    roadmapActivityRetry: 'जवळपास बरोबर — हे पाऊल उघडण्यासाठी दुसरा पर्याय निवडा.',
    learnTitle: 'छोटे धडे',
    learnSubtitle: 'सोप्या शब्दांत 2 मिनिटांची मार्गदर्शिका.',
    learnFilterAll: 'सर्व',
    learnFilterPaths: 'मार्ग',
    learnFilterSkills: 'कौशल्ये',
    learnFilterDone: 'पूर्ण झालेले',
    learnDurationChip: '2 मिनिटे',
    learnMarkDone: 'पूर्ण झाले नोंदवा (+10 XP)',
    learnCompletedChip: 'पूर्ण',
    learnEmptyTitle: 'या गटात अजून धडे नाहीत',
    learnEmptyMessage: 'पहिला बॅज मिळवण्यासाठी "सर्व" मधून कोणताही 2 मिनिटांचा धडा निवडा.',
    learnShowAllBtn: 'सर्व धडे पहा',
    lessons: const [
      LessonCopy(
        id: 'l1',
        emoji: '🧭',
        category: 'paths',
        title: 'शाखा ही दारे आहेत, बंदिस्त खोली नाही',
        summary: 'आधुनिक कामात वाणिज्य, कला आणि विज्ञान कसे एकत्र येतात.',
        takeaways: [
          'इयत्ता 11 वीची शाखा डिझाइन किंवा तंत्रज्ञानाचे मार्ग बंद करत नाही.',
          'व्यावसायिक डिप्लोमा दहावी किंवा बारावीनंतर थेट प्रात्यक्षिक संधी देतात.',
          'दोन आवडी एकत्र आणल्यास सर्वात भक्कम करिअर घडते.',
        ],
      ),
      LessonCopy(
        id: 'l2',
        emoji: '☀️',
        category: 'paths',
        title: 'क्लीन एनर्जी करिअरची ओळख',
        summary: 'सौर तंत्रज्ञ, ग्रिड नियोजक आणि स्थानिक हरित उपक्रम.',
        takeaways: [
          'जिल्हा स्तरावर प्रशिक्षित सौर तंत्रज्ञांची मोठी गरज आहे.',
          'ITI आणि पॉलिटेक्निक मधून थेट शिकाऊ संधी मिळतात.',
          'पाठांतरापेक्षा मूलभूत गणित आणि सुरक्षिततेची सवय अधिक महत्त्वाची आहे.',
        ],
      ),
      LessonCopy(
        id: 'l3',
        emoji: '💬',
        category: 'skills',
        title: 'घरी करिअरबद्दल कसे बोलावे',
        summary: 'पालकांशी खर्च, कालावधी आणि माहिती शांतपणे मांडा.',
        takeaways: [
          'फक्त गोंधळ सांगण्याऐवजी दोन ठोस पर्याय समोर ठेवा.',
          'प्रवेश तारखा, शुल्क आणि जवळची महाविद्यालये एकत्र दाखवा.',
          'मोठ्या निर्णयापूर्वी एका छोट्या कार्यशाळेची परवानगी मागा.',
        ],
      ),
      LessonCopy(
        id: 'l4',
        emoji: '📐',
        category: 'skills',
        title: 'प्रॉडक्ट डिझायनर नेमके काय करतात',
        summary: 'लोकांचे ऐकणे, रेखाटन करणे आणि सोपी साधने तपासणे.',
        takeaways: [
          'चांगले डिझाइन म्हणजे वस्तू वापरण्यास सोपी करणे.',
          'स्थानिक दुकाने किंवा शेताचे निरीक्षण केल्यास उत्तम कल्पना सुचतात.',
          'साध्या वहीतूनही तुम्ही तुमचा पोर्टफोलिओ सुरू करू शकता.',
        ],
      ),
      LessonCopy(
        id: 'l5',
        emoji: '🤖',
        category: 'paths',
        title: 'AI-DS, ML, ECE आणि CSE मधील फरक',
        summary: 'तुम्हाला काय घडवायला आवडते त्यानुसार योग्य अभियांत्रिकी शाखा निवडा.',
        takeaways: [
          'CSE सॉफ्टवेअर अ‍ॅप्स, क्लाउड सिस्टम आणि सायबर सुरक्षा तयार करते.',
          'AI-DS आणि ML मध्ये पायथन, डेटा पॅटर्न आणि स्मार्ट मॉडेल्सवर काम होते.',
          'ECE इलेक्ट्रॉनिक चिप्स, IoT सेन्सर बोर्ड आणि 5G नेटवर्कवर लक्ष केंद्रित करते.',
        ],
      ),
      LessonCopy(
        id: 'l6',
        emoji: '🩺',
        category: 'paths',
        title: 'NEET, MBBS, BDS आणि फार्मसी मार्ग',
        summary: 'बारावी PCB नंतर वैद्यकीय आणि औषधनिर्माण पदव्यांची शांतपणे तुलना करा.',
        takeaways: [
          'NEET-UG (NCERT जीवशास्त्र व रसायनशास्त्र) मधून MBBS, BDS आणि BAMS प्रवेश मिळतो.',
          'B.Sc नर्सिंग आणि अलाईड हेल्थ रुग्णालयातील थेट सेवेची संधी देतात.',
          'B.Pharm आणि बायोटेकमधून औषध संशोधन व क्लिनिकल चाचण्यांचे करिअर घडते.',
        ],
      ),
      LessonCopy(
        id: 'l7',
        emoji: '🎖️',
        category: 'skills',
        title: 'NDA विंग आणि 5-दिवसांचा SSB प्रवास',
        summary: 'UPSC NDA लेखी परीक्षा, फिटनेस आणि नेतृत्व कौशल्ये समजून घ्या.',
        takeaways: [
          'लेखी परीक्षेत इयत्ता 11–12 वीचे गणित आणि GAT (इंग्रजी + सामान्य ज्ञान) असते.',
          'वायुसेना आणि नौदल विंगसाठी बारावीत भौतिकशास्त्र व गणित आवश्यक आहे.',
          '5-दिवसांच्या SSB मध्ये प्रामाणिक टीमवर्क, स्पष्ट बोलणे आणि शांत निर्णयक्षमता पाहिली जाते.',
        ],
      ),
    ],
    profileTitle: 'तुमची प्रोफाइल',
    profileName: 'आरव कुलकर्णी',
    profileLevelTitle: 'सूर्योदय टप्पा 3',
    profileNextLevelHint: 'दररोज 2 मिनिटांची शांत पावले टाकत रहा.',
    profileBadgesTitle: 'मिळवलेले बॅजेस',
    profileLanguageTitle: 'अ‍ॅपची भाषा',
    profileClassTitle: 'सध्याची इयत्ता',
    classPrefix: (cls) => 'इयत्ता $cls वी',
    badgeEarnedLabel: 'मिळाले',
    badgeLockedLabel: 'लॉक',
    badges: const [
      BadgeCopy(emoji: '🌅', title: 'पहिली पहाट', unlocked: true),
      BadgeCopy(emoji: '🔥', title: '7-दिवस ठिणगी', unlocked: true),
      BadgeCopy(emoji: '🧭', title: 'जिज्ञासू मन', unlocked: true),
      BadgeCopy(emoji: '🏔️', title: 'मार्गदर्शक', unlocked: false),
    ],
    loginWelcomeTitle: 'दिशामध्ये स्वागत आहे',
    loginSubtitle: 'तुमचा सूर्योदय प्रवास सुरू आणि जतन करण्यासाठी तीन छोटी पावले.',
    loginStepTemplate: (step, total) => 'पाऊल $step / $total',
    loginNameLabel: 'तुमचे नाव',
    loginNameHint: 'उदा. आरव किंवा प्रिया',
    loginContactLabel: 'फोन किंवा ईमेल (ऐच्छिक)',
    loginContactHint: 'उदा. 9876543210',
    loginNameError: 'पुढे जाण्यासाठी कृपया तुमचे नाव लिहा.',
    loginContinueBtn: 'पुढील पाऊल',
    loginSetupTitle: 'तुमची भाषा आणि इयत्ता निवडा',
    loginStartBtn: 'माझा सूर्योदय मार्ग सुरू करा',
    signOutBtn: 'विद्यार्थी बदला / साइन आउट',
    loginPinCreateTitle: 'प्रगती जतन करण्यासाठी 4-अंकी पिन सेट करा',
    loginPinVerifyTitle: 'पुढे जाण्यासाठी तुमचा जतन केलेला 4-अंकी पिन टाका',
    loginPinLabel: '4-अंकी पिन',
    loginPinHint: 'उदा. 1234',
    loginPinFormatError: 'कृपया 4 अंकांचा योग्य पिन (0–9) टाका.',
    loginPinMismatchError: 'हा पिन तुमच्या जतन केलेल्या प्रोफाइलशी जुळत नाही.',
    loginResetPinLink: 'नवीन प्रोफाइलसह पुन्हा सुरुवात करा',
    activityTitle: 'अलीकडील घडामोडी',
    activityEmptyTitle: 'अजून कोणतीही नोंद नाही',
    activityEmptyMsg:
        'तुमची प्रगती पाहण्यासाठी प्रश्नमंजुषा, धडे, मार्ग किंवा दिशा AI वापरा.',
    activitySignedIn: (name) => '$name म्हणून साइन इन केले',
    activityChangedLang: (lang) => 'भाषा बदलून $lang निवडली',
    activityChangedClass: (cls) => 'सध्याची इयत्ता बदलून इयत्ता $cls वी केली',
    activityCompletedQuiz: (career) => 'प्रश्नमंजुषा पूर्ण • सर्वोत्तम जुळणूक: $career',
    activityRoadmapStep: (stepTitle) => 'पाऊल पूर्ण केले: $stepTitle',
    activityLessonDone: (lessonTitle) => 'धडा पूर्ण केला: $lessonTitle',
    activityAskedAi: (preview) => 'दिशा AI ला विचारले: $preview',
    activityContinuePath: 'दैनिक तपासणी पाऊल पूर्ण केले',
    justNowLabel: 'आत्ताच',
    aiCardTitle: 'दिशा AI मार्गदर्शकाला विचारा',
    aiCardSubtitle:
        'शाखा, डिप्लोमा किंवा घरी बोलण्याबद्दल शंका आहे का? सोप्या शब्दांत विचारा.',
    aiCardButton: 'दिशा AI उघडा',
    aiAskAboutPath: 'या मार्गाबद्दल दिशा AI ला विचारा',
    aiTitle: 'दिशा AI मार्गदर्शक',
    aiGreeting: (name) =>
        'नमस्कार $name! विषय, करिअर किंवा पुढच्या पावलांबद्दल मनातली शंका विचारा.',
    aiInputHint: 'शाखा, नोकरी किंवा कॉलेजविषयी विचारा...',
    aiThinking: 'दिशा AI विचार करत आहे...',
    aiEmptyError: 'कृपया प्रश्न लिहा किंवा वरीलपैकी एक सूचना निवडा.',
    aiQuickPrompts: const [
      'इयत्ता 10 वी नंतरचे चांगले पर्याय?',
      'माझा सर्वोत्तम करिअर पर्याय समजावून सांगा',
      'AI-DS, ECE, NEET आणि NDA ची तुलना करा',
      'पालकांशी शांतपणे कसे बोलावे?',
      'आजच सुरू करता येतील अशी मोफत कौशल्ये',
    ],
    aiLiveBadge: 'Gemini लाइव्ह',
    aiOfflineBadge: 'ऑफलाइन मार्गदर्शक',
    aiConnectBtn: 'Gemini की',
    aiKeySheetTitle: 'लाइव्ह Gemini AI जोडा',
    aiKeySheetSubtitle:
        'लाइव्ह AI उत्तरांसाठी Google Gemini API की टाका. इंटरनेट नसल्यास दिशा आपोआप ऑफलाइन मार्गदर्शक वापरते.',
    aiKeyInputLabel: 'Gemini API की',
    aiKeySaveBtn: 'की जतन करा',
    aiKeyClearBtn: 'फक्त ऑफलाइन मार्गदर्शक वापरा',
    aiFallbackNotice:
        'Gemini शी संपर्क न झाल्याने ऑफलाइन मार्गदर्शकाने उत्तर दिले.',
    weeklyXpTitle: 'साप्ताहिक XP आणि वेग',
    weeklyXpSubtitle: 'मागील 7 दिवस • आज केशरी रंगात',
    todayLabel: 'आज',
    weekdayShort: const ['सो', 'मं', 'बु', 'गु', 'शु', 'श', 'र'],
  );
}

class QuizQuestionCopy {
  const QuizQuestionCopy({
    required this.question,
    required this.options,
  });

  final String question;
  final List<QuizOptionCopy> options;
}

class QuizOptionCopy {
  const QuizOptionCopy({
    required this.emoji,
    required this.label,
    required this.trackIndex,
  });

  final String emoji;
  final String label;
  final int trackIndex;
}

class CareerTrackCopy {
  const CareerTrackCopy({
    required this.emoji,
    required this.title,
    required this.summary,
    required this.tags,
    this.entranceInfo = '',
    this.timeline = '',
    this.specializations = const [],
  });

  final String emoji;
  final String title;
  final String summary;
  final List<String> tags;
  final String entranceInfo;
  final String timeline;
  final List<CareerSpecializationCopy> specializations;
}

class RoadmapStepCopy {
  const RoadmapStepCopy({
    required this.title,
    required this.description,
    required this.xpLabel,
    required this.activityPrompt,
    required this.activityOptions,
    required this.correctOptionIndex,
  });

  final String title;
  final String description;
  final String xpLabel;
  final String activityPrompt;
  final List<String> activityOptions;
  final int correctOptionIndex;
}

class LessonCopy {
  const LessonCopy({
    required this.id,
    required this.emoji,
    required this.category,
    required this.title,
    required this.summary,
    required this.takeaways,
  });

  final String id;
  final String emoji;
  final String category;
  final String title;
  final String summary;
  final List<String> takeaways;
}

class BadgeCopy {
  const BadgeCopy({
    required this.emoji,
    required this.title,
    required this.unlocked,
  });

  final String emoji;
  final String title;
  final bool unlocked;
}
