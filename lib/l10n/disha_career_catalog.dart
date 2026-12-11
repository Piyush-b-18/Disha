import 'disha_strings.dart';

/// Detailed specialization inside a major career track (e.g., AI-DS, ML, ECE).
class CareerSpecializationCopy {
  const CareerSpecializationCopy({
    required this.name,
    required this.focus,
    required this.roles,
  });

  final String name;
  final String focus;
  final String roles;
}

/// Rich career catalog providing Engineering, Doctor, NDA, and Agri-Tech tracks,
/// specializations, adaptive quiz branches, and 6-step roadmaps in EN, HI, MR.
abstract final class DishaCareerCatalog {
  static List<CareerTrackCopy> tracksFor(DishaLanguage lang) {
    switch (lang) {
      case DishaLanguage.en:
        return _tracksEn;
      case DishaLanguage.hi:
        return _tracksHi;
      case DishaLanguage.mr:
        return _tracksMr;
    }
  }

  static QuizQuestionCopy rootQuestionFor(DishaLanguage lang) {
    switch (lang) {
      case DishaLanguage.en:
        return _rootEn;
      case DishaLanguage.hi:
        return _rootHi;
      case DishaLanguage.mr:
        return _rootMr;
    }
  }

  static List<QuizQuestionCopy> followUpsFor(
    DishaLanguage lang,
    int rootTrackIndex,
  ) {
    final safe = rootTrackIndex.clamp(0, 3);
    switch (lang) {
      case DishaLanguage.en:
        return _followUpsEn[safe];
      case DishaLanguage.hi:
        return _followUpsHi[safe];
      case DishaLanguage.mr:
        return _followUpsMr[safe];
    }
  }

  static List<List<RoadmapStepCopy>> roadmapsFor(DishaLanguage lang) {
    switch (lang) {
      case DishaLanguage.en:
        return _roadmapsEn;
      case DishaLanguage.hi:
        return _roadmapsHi;
      case DishaLanguage.mr:
        return _roadmapsMr;
    }
  }

  // ---------------------------------------------------------------------------
  // ENGLISH
  // ---------------------------------------------------------------------------

  static const List<CareerTrackCopy> _tracksEn = [
    CareerTrackCopy(
      emoji: '⚙️',
      title: 'Engineering & Tech',
      summary:
          'Build smart software, AI systems, microchips, machines, and clean infrastructure.',
      tags: ['PCM (Physics, Chem, Maths)', 'JEE / CET', '4-yr B.Tech / 3-yr Diploma'],
      entranceInfo: 'JEE Main, JEE Advanced, State CET (MHT-CET), or Polytechnic',
      timeline: '4 years B.Tech / B.E. or 3 years Diploma after Class 10',
      specializations: [
        CareerSpecializationCopy(
          name: 'AI-DS (AI & Data Science)',
          focus: 'Combine Python, statistics, and AI tools to solve real problems.',
          roles: 'AI Engineer, Data Analyst, Decision Scientist',
        ),
        CareerSpecializationCopy(
          name: 'DS (Data Science)',
          focus: 'Clean, visualise, and find patterns inside large real-world datasets.',
          roles: 'Data Scientist, BI Analyst, Product Analyst',
        ),
        CareerSpecializationCopy(
          name: 'ML (Machine Learning)',
          focus: 'Train smart prediction models for vision, speech, and health.',
          roles: 'ML Engineer, Applied AI Developer',
        ),
        CareerSpecializationCopy(
          name: 'ECE (Electronics & Comm.)',
          focus: 'Design circuits, embedded chips, IoT sensors, and 5G networks.',
          roles: 'Embedded Engineer, VLSI Designer, Telecom Lead',
        ),
        CareerSpecializationCopy(
          name: 'CSE (Computer Science)',
          focus: 'Core software engineering, cloud apps, and cybersecurity.',
          roles: 'Software Engineer, Cloud Architect',
        ),
        CareerSpecializationCopy(
          name: 'Mechanical & Civil',
          focus: 'EV vehicles, robotics, green buildings, and smart bridges.',
          roles: 'Design Engineer, EV Systems Engineer',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🩺',
      title: 'Doctor & Medical',
      summary:
          'Care for patients, diagnose illnesses, research new medicines, and lead community clinics.',
      tags: ['PCB (Physics, Chem, Bio)', 'NEET-UG', 'MBBS / BDS / BAMS / Pharma'],
      entranceInfo: 'NEET-UG (MBBS/BDS/BAMS), State Nursing & Pharmacy CET',
      timeline: '5.5 years MBBS (with internship) or 4 years B.Pharm / Nursing',
      specializations: [
        CareerSpecializationCopy(
          name: 'MBBS (Physician & Surgeon)',
          focus: 'Full clinical diagnosis, hospital care, and later MD/MS speciality.',
          roles: 'General Physician, Paediatrician, Surgeon',
        ),
        CareerSpecializationCopy(
          name: 'BDS (Dental Surgery)',
          focus: 'Oral health, orthodontics, and clinical dental care.',
          roles: 'Dental Surgeon, Orthodontist',
        ),
        CareerSpecializationCopy(
          name: 'BAMS / BHMS (AYUSH)',
          focus: 'Integrative and traditional Indian medical practice.',
          roles: 'Ayurvedic Doctor, Wellness Specialist',
        ),
        CareerSpecializationCopy(
          name: 'B.Pharm & Biotech',
          focus: 'Drug discovery, vaccine testing, and clinical trials.',
          roles: 'Pharmacologist, Clinical Research Associate',
        ),
        CareerSpecializationCopy(
          name: 'Health Data & Allied',
          focus: 'Clinic diagnostics, nursing leadership, and medical informatics.',
          roles: 'Clinical Analyst, Critical Care Nurse',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🎖️',
      title: 'NDA & Defence',
      summary:
          'Serve the nation with discipline, leadership, aviation, engineering, and strategic teamwork.',
      tags: ['Maths + GAT', 'UPSC NDA & SSB', 'Army / Air Force / Navy'],
      entranceInfo: 'UPSC NDA Written Exam (Maths + GAT) followed by 5-day SSB',
      timeline: '3 years at NDA Khadakwasla + 1 year service academy training',
      specializations: [
        CareerSpecializationCopy(
          name: 'Army Wing',
          focus: 'Infantry, armoured corps, artillery, and field leadership.',
          roles: 'Commissioned Army Officer',
        ),
        CareerSpecializationCopy(
          name: 'Air Force Wing (Flying & Tech)',
          focus: 'Requires Class 12 Physics & Maths for fighter/transport flying or tech.',
          roles: 'IAF Pilot, Aeronautical Engineer',
        ),
        CareerSpecializationCopy(
          name: 'Naval Academy',
          focus: 'Requires Physics & Maths for ships, submarines, and naval ops.',
          roles: 'Indian Navy Officer, Marine Engineer',
        ),
        CareerSpecializationCopy(
          name: 'Signals & Cyber Defence',
          focus: 'Satellite comms, radar networks, and cyber security.',
          roles: 'Defence Signals & Cyber Specialist',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🌱',
      title: 'Agri-Tech & Design',
      summary:
          'Blend rural impact, solar energy, and human-centred design to build everyday tools.',
      tags: ['Any Stream + Design', 'UCEED / NID / ITI', 'B.Des / Diploma'],
      entranceInfo: 'UCEED, NID DAT, State Design & Polytechnic / ITI admissions',
      timeline: '4 years B.Des / B.Tech or 2–3 years ITI / Diploma',
      specializations: [
        CareerSpecializationCopy(
          name: 'Product & UX Design',
          focus: 'Design clear mobile apps and easy-to-use physical tools.',
          roles: 'Product Designer, UX Researcher',
        ),
        CareerSpecializationCopy(
          name: 'Smart Agri-Tech',
          focus: 'Soil sensors, drip automation, and crop advisory tools.',
          roles: 'Agri-Tech Specialist, Field Innovator',
        ),
        CareerSpecializationCopy(
          name: 'Clean Energy & Solar',
          focus: 'Solar micro-grids, EV charging, and battery maintenance.',
          roles: 'Solar Grid Technician, Energy Planner',
        ),
      ],
    ),
  ];

  static const QuizQuestionCopy _rootEn = QuizQuestionCopy(
    question: 'Which big world pulls your curiosity first?',
    options: [
      QuizOptionCopy(emoji: '⚙️', label: 'Engineering, AI & Tech', trackIndex: 0),
      QuizOptionCopy(emoji: '🩺', label: 'Doctor & Medical Care', trackIndex: 1),
      QuizOptionCopy(emoji: '🎖️', label: 'NDA & Defence Forces', trackIndex: 2),
      QuizOptionCopy(emoji: '🌱', label: 'Agri-Tech & Design', trackIndex: 3),
    ],
  );

  static const List<List<QuizQuestionCopy>> _followUpsEn = [
    // Track 0: Engineering follow-ups
    [
      QuizQuestionCopy(
        question: 'Which Engineering branch sounds most exciting?',
        options: [
          QuizOptionCopy(emoji: '🤖', label: 'AI-DS & Data Science', trackIndex: 0),
          QuizOptionCopy(emoji: '🧠', label: 'Machine Learning (ML)', trackIndex: 0),
          QuizOptionCopy(emoji: '🔌', label: 'ECE & Microchips', trackIndex: 0),
          QuizOptionCopy(emoji: '🏗️', label: 'Mechanical & Civil', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'What would you love building in college?',
        options: [
          QuizOptionCopy(emoji: '📊', label: 'Smart data dashboards', trackIndex: 0),
          QuizOptionCopy(emoji: '🤖', label: 'Voice or vision AI', trackIndex: 0),
          QuizOptionCopy(emoji: '📡', label: 'IoT sensor hardware', trackIndex: 0),
          QuizOptionCopy(emoji: '🚗', label: 'EVs & clean machines', trackIndex: 3),
        ],
      ),
      QuizQuestionCopy(
        question: 'Which study route fits you after Class 10/12?',
        options: [
          QuizOptionCopy(emoji: '🎯', label: 'JEE / CET → B.Tech', trackIndex: 0),
          QuizOptionCopy(emoji: '🛠️', label: '3-yr Polytechnic Diploma', trackIndex: 0),
          QuizOptionCopy(emoji: '💻', label: 'Coding + AI projects', trackIndex: 0),
          QuizOptionCopy(emoji: '🎖️', label: 'Defence Tech (TES/NDA)', trackIndex: 2),
        ],
      ),
    ],
    // Track 1: Doctor follow-ups
    [
      QuizQuestionCopy(
        question: 'Which part of Medical care interests you most?',
        options: [
          QuizOptionCopy(emoji: '🩺', label: 'MBBS Doctor & Clinics', trackIndex: 1),
          QuizOptionCopy(emoji: '🦷', label: 'BDS Dental Surgery', trackIndex: 1),
          QuizOptionCopy(emoji: '🌿', label: 'BAMS / Holistic Care', trackIndex: 1),
          QuizOptionCopy(emoji: '💊', label: 'Pharmacy & Lab Research', trackIndex: 1),
        ],
      ),
      QuizQuestionCopy(
        question: 'Which biology topic do you enjoy reading?',
        options: [
          QuizOptionCopy(emoji: '❤️', label: 'Human body & organs', trackIndex: 1),
          QuizOptionCopy(emoji: '🧬', label: 'Cells & genetics', trackIndex: 1),
          QuizOptionCopy(emoji: '🧪', label: 'How medicines work', trackIndex: 1),
          QuizOptionCopy(emoji: '📈', label: 'Clinic health data', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'How do you feel about your study timeline?',
        options: [
          QuizOptionCopy(emoji: '📚', label: 'Ready for NEET + MBBS', trackIndex: 1),
          QuizOptionCopy(emoji: '🏥', label: '4-yr Nursing / Allied', trackIndex: 1),
          QuizOptionCopy(emoji: '🔬', label: 'B.Pharm / Biotech lab', trackIndex: 1),
          QuizOptionCopy(emoji: '🌱', label: 'Rural health design', trackIndex: 3),
        ],
      ),
    ],
    // Track 2: NDA follow-ups
    [
      QuizQuestionCopy(
        question: 'Which NDA wing inspires you most?',
        options: [
          QuizOptionCopy(emoji: '🪖', label: 'Indian Army Wing', trackIndex: 2),
          QuizOptionCopy(emoji: '✈️', label: 'Air Force (Flying/Tech)', trackIndex: 2),
          QuizOptionCopy(emoji: '⚓', label: 'Indian Naval Academy', trackIndex: 2),
          QuizOptionCopy(emoji: '📡', label: 'Signals & Cyber Defence', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'Which daily routine sounds rewarding?',
        options: [
          QuizOptionCopy(emoji: '🏃', label: 'Morning PT & teamwork', trackIndex: 2),
          QuizOptionCopy(emoji: '🧭', label: 'Maps, strategy & lead', trackIndex: 2),
          QuizOptionCopy(emoji: '📐', label: 'Maths & aviation tech', trackIndex: 2),
          QuizOptionCopy(emoji: '🔧', label: 'Field engineering ops', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'What will you focus on first for NDA?',
        options: [
          QuizOptionCopy(emoji: '📝', label: 'NDA Maths + GAT exam', trackIndex: 2),
          QuizOptionCopy(emoji: '🗣️', label: 'SSB speaking & clarity', trackIndex: 2),
          QuizOptionCopy(emoji: '💪', label: 'Fitness & NCC drills', trackIndex: 2),
          QuizOptionCopy(emoji: '🩺', label: 'AFMC Medical route', trackIndex: 1),
        ],
      ),
    ],
    // Track 3: Agri-Tech & Design follow-ups
    [
      QuizQuestionCopy(
        question: 'Which practical field pulls you in first?',
        options: [
          QuizOptionCopy(emoji: '🎨', label: 'Product & UX Design', trackIndex: 3),
          QuizOptionCopy(emoji: '🚜', label: 'Smart Agri-Tech', trackIndex: 3),
          QuizOptionCopy(emoji: '☀️', label: 'Clean Solar Energy', trackIndex: 3),
          QuizOptionCopy(emoji: '🤖', label: 'AI for rural apps', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'How do you enjoy solving an everyday problem?',
        options: [
          QuizOptionCopy(emoji: '✏️', label: 'Sketching simple ideas', trackIndex: 3),
          QuizOptionCopy(emoji: '🌾', label: 'Testing on real farms', trackIndex: 3),
          QuizOptionCopy(emoji: '⚡', label: 'Wiring solar setups', trackIndex: 3),
          QuizOptionCopy(emoji: '📊', label: 'Reading sensor data', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'Which college or skill path sounds best?',
        options: [
          QuizOptionCopy(emoji: '🏛️', label: 'UCEED / NID → B.Des', trackIndex: 3),
          QuizOptionCopy(emoji: '🔧', label: 'ITI / Polytechnic Solar', trackIndex: 3),
          QuizOptionCopy(emoji: '🌱', label: 'B.Sc Agri + Tech', trackIndex: 3),
          QuizOptionCopy(emoji: '⚙️', label: 'B.Tech Engineering', trackIndex: 0),
        ],
      ),
    ],
  ];

  static const List<List<RoadmapStepCopy>> _roadmapsEn = [
    // 0: Engineering (AI-DS, DS, ML, ECE, CSE, Mech)
    [
      RoadmapStepCopy(
        title: 'Pick your Engineering focus',
        description: 'Explore AI-DS, ML, Data Science, ECE, CSE, and Mechanical.',
        xpLabel: '+15 XP',
        activityPrompt: 'Which branch builds prediction models & smart apps?',
        activityOptions: ['AI-DS & ML', 'Only hand painting'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'See what ECE vs CSE engineers do',
        description: 'ECE designs chips & 5G sensors; CSE & AI-DS build software & data models.',
        xpLabel: '+15 XP',
        activityPrompt: 'Who designs embedded microchips and IoT boards?',
        activityOptions: ['ECE Engineer', 'Only book editors'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Map JEE, CET & Polytechnic',
        description: 'Compare 4-year B.Tech (after 12th PCM) and 3-year Diploma (after 10th).',
        xpLabel: '+15 XP',
        activityPrompt: 'Which subjects are needed in Class 11–12 for B.Tech?',
        activityOptions: ['Physics, Chem & Maths', 'Only History'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Try a mini AI-DS data puzzle',
        description: 'A weather dataset has 200 rows with missing temperatures.',
        xpLabel: '+15 XP',
        activityPrompt: 'What should a Data Scientist do before training ML?',
        activityOptions: ['Clean missing rows first', 'Guess random numbers'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Build 1 tiny weekend project',
        description: 'Start a notebook sketch, Python script, or LED circuit.',
        xpLabel: '+15 XP',
        activityPrompt: 'What helps most in engineering interviews?',
        activityOptions: ['Real working mini-projects', 'Zero practice'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Save your Engineering talk guide',
        description: 'Compare college fees, branches (AI-DS/ECE/CSE), and scholarships.',
        xpLabel: '+15 XP',
        activityPrompt: 'What makes branch choice smarter?',
        activityOptions: ['Matching interest + projects', 'Copying friends blindly'],
        correctOptionIndex: 0,
      ),
    ],
    // 1: Doctor & Medical
    [
      RoadmapStepCopy(
        title: 'Explore Medical careers',
        description: 'Compare MBBS, BDS, BAMS, B.Pharm, Nursing, and Allied Health.',
        xpLabel: '+15 XP',
        activityPrompt: 'Which Class 11–12 group leads to Medical & Pharma?',
        activityOptions: ['Physics, Chem & Biology', 'Only Commerce'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Understand NEET-UG structure',
        description: 'NEET tests NCERT Physics, Chemistry, and Biology (720 marks).',
        xpLabel: '+15 XP',
        activityPrompt: 'Which book forms the core of NEET Biology?',
        activityOptions: ['NCERT Class 11 & 12', 'Random fiction novels'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Read a rural doctor story',
        description: 'Dr. Meera uses clear checklists in district clinics to spot fever trends early.',
        xpLabel: '+15 XP',
        activityPrompt: 'What helps a doctor treat patients calmly?',
        activityOptions: ['Listening + clear notes', 'Rushing without asking'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Compare Clinical vs Pharma labs',
        description: 'MBBS treats patients directly; B.Pharm develops and tests safe medicines.',
        xpLabel: '+15 XP',
        activityPrompt: 'Who tests new medicine safety in laboratories?',
        activityOptions: ['Pharmacologist / B.Pharm', 'Bridge architect'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Try a mini clinic triage check',
        description: 'Two patients arrive: one with mild cold, one with high fever & dehydration.',
        xpLabel: '+15 XP',
        activityPrompt: 'Who should the clinic check first?',
        activityOptions: ['High fever & dehydration', 'Check neither'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Save Medical family guide',
        description: 'Summary of government vs private seat fees and backup health degrees.',
        xpLabel: '+15 XP',
        activityPrompt: 'Why keep B.Pharm or Nursing alongside NEET?',
        activityOptions: ['Strong backup health careers', 'No reason at all'],
        correctOptionIndex: 0,
      ),
    ],
    // 2: NDA & Defence
    [
      RoadmapStepCopy(
        title: 'Explore the 3 NDA Wings',
        description: 'Army, Navy, and Air Force train together at NDA Khadakwasla.',
        xpLabel: '+15 XP',
        activityPrompt: 'Which exam selects cadets for NDA?',
        activityOptions: ['UPSC NDA + SSB', 'Cooking contest'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Check Air Force & Navy subjects',
        description: 'Army allows any Class 12 stream; Air Force & Navy require Physics & Maths.',
        xpLabel: '+15 XP',
        activityPrompt: 'Which subjects are mandatory for NDA Air Force Wing?',
        activityOptions: ['Physics & Maths', 'Only Drawing'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Understand the 5-day SSB',
        description: 'SSB checks Officer-Like Qualities: teamwork, courage, and clear thinking.',
        xpLabel: '+15 XP',
        activityPrompt: 'What matters most in SSB group tasks?',
        activityOptions: ['Honest teamwork & calm lead', 'Shouting over others'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Plan UPSC Maths + GAT',
        description: 'Paper 1 is Maths (300 marks); Paper 2 is English + General Ability (600 marks).',
        xpLabel: '+15 XP',
        activityPrompt: 'How should you prepare for Paper 1 Maths?',
        activityOptions: ['Daily timed NCERT practice', 'Skip Maths completely'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Build a daily fitness habit',
        description: 'Running, push-ups, and outdoor sports build stamina for academy life.',
        xpLabel: '+15 XP',
        activityPrompt: 'Which routine builds NDA stamina best?',
        activityOptions: ['30 min daily run & stretch', 'Sitting all week'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Save NDA checklist for home',
        description: 'Age window (16.5–19.5 yrs), medical standards, and NCC entry notes.',
        xpLabel: '+15 XP',
        activityPrompt: 'What is the NDA entry age range?',
        activityOptions: ['16.5 to 19.5 years', '35 to 45 years'],
        correctOptionIndex: 0,
      ),
    ],
    // 3: Agri-Tech & Design
    [
      RoadmapStepCopy(
        title: 'Discover design & rural tech',
        description: 'See how UX, Product Design, Solar, and Agri-Tech improve daily life.',
        xpLabel: '+15 XP',
        activityPrompt: 'Which mix fits Agri-Tech Design best?',
        activityOptions: ['Biology + Design', 'Memorising dates'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Explore 3 subject links',
        description: 'Saw how Biology, Solar, and Design work together.',
        xpLabel: '+15 XP',
        activityPrompt: 'How does Design help a science idea?',
        activityOptions: ['Makes it easy to use', 'Adds extra steps'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Watch 1 career story',
        description: 'Priya from Nashik tested a low-cost water tool directly with village farmers.',
        xpLabel: '+15 XP',
        activityPrompt: 'What did Priya test first with farmers?',
        activityOptions: ['A simple moisture dial', 'A 40-page manual'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Compare Diploma vs B.Des',
        description: 'Clear UCEED/NID 4-year B.Des and 2–3 year Polytechnic/ITI routes.',
        xpLabel: '+15 XP',
        activityPrompt: 'Which exams open IIT/NID Design degrees?',
        activityOptions: ['UCEED & NID DAT', 'Driving test'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Try a mini soil-sensor puzzle',
        description: 'A farmer wants to know when soil is dry without opening an app.',
        xpLabel: '+15 XP',
        activityPrompt: 'Which indicator works best in bright sunlight?',
        activityOptions: ['Orange LED + beep', 'Tiny grey text'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'Save your family talk guide',
        description: 'One-page summary to share calmly with your parents.',
        xpLabel: '+15 XP',
        activityPrompt: 'What makes a career talk at home easier?',
        activityOptions: ['Sharing fees & local colleges', 'Waiting until exam day'],
        correctOptionIndex: 0,
      ),
    ],
  ];

  // ---------------------------------------------------------------------------
  // HINDI
  // ---------------------------------------------------------------------------

  static const List<CareerTrackCopy> _tracksHi = [
    CareerTrackCopy(
      emoji: '⚙️',
      title: 'इंजीनियरिंग और टेक',
      summary: 'स्मार्ट AI सिस्टम, सॉफ्टवेयर, माइक्रोचिप, मशीनें और आधुनिक बुनियादी ढाँचा बनाएँ।',
      tags: ['PCM (भौतिकी, रसायन, गणित)', 'JEE / CET', 'B.Tech / डिप्लोमा'],
      entranceInfo: 'JEE Main, JEE Advanced, राज्य CET, या पॉलिटेक्निक',
      timeline: '4 वर्षीय B.Tech / B.E. या 10वीं के बाद 3 वर्षीय डिप्लोमा',
      specializations: [
        CareerSpecializationCopy(
          name: 'AI-DS (AI और डेटा साइंस)',
          focus: 'पायथन, सांख्यिकी और AI टूल्स से वास्तविक समस्याएँ हल करना।',
          roles: 'AI इंजीनियर, डेटा विश्लेषक',
        ),
        CareerSpecializationCopy(
          name: 'DS (डेटा साइंस)',
          focus: 'बड़े डेटा से उपयोगी पैटर्न और चार्ट निकालना।',
          roles: 'डेटा साइंटिस्ट, BI विश्लेषक',
        ),
        CareerSpecializationCopy(
          name: 'ML (मशीन लर्निंग)',
          focus: 'आवाज़, तस्वीर और स्वास्थ्य के लिए स्मार्ट मॉडल प्रशिक्षित करना।',
          roles: 'ML इंजीनियर, अप्लाइड AI डेवलपर',
        ),
        CareerSpecializationCopy(
          name: 'ECE (इलेक्ट्रॉनिक्स और कम्युनिकेशन)',
          focus: 'सर्किट, एम्बेडेड चिप्स, IoT सेंसर और 5G नेटवर्क डिज़ाइन करना।',
          roles: 'एम्बेडेड इंजीनियर, VLSI डिज़ाइनर',
        ),
        CareerSpecializationCopy(
          name: 'CSE (कंप्यूटर साइंस)',
          focus: 'सॉफ्टवेयर इंजीनियरिंग, क्लाउड ऐप और साइबर सुरक्षा।',
          roles: 'सॉफ्टवेयर इंजीनियर, क्लाउड आर्किटेक्ट',
        ),
        CareerSpecializationCopy(
          name: 'मैकेनिकल और सिविल',
          focus: 'EV वाहन, रोबोटिक्स, हरित भवन और स्मार्ट पुल।',
          roles: 'डिज़ाइन इंजीनियर, EV सिस्टम इंजीनियर',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🩺',
      title: 'डॉक्टर और मेडिकल',
      summary: 'मरीज़ों का इलाज करें, नई दवाओं पर शोध करें और स्वास्थ्य सेवा का नेतृत्व करें।',
      tags: ['PCB (भौतिकी, रसायन, जीवविज्ञान)', 'NEET-UG', 'MBBS / BDS / BAMS / फार्मा'],
      entranceInfo: 'NEET-UG (MBBS/BDS/BAMS), राज्य नर्सिंग व फार्मेसी परीक्षा',
      timeline: '5.5 वर्ष MBBS (इंटर्नशिप सहित) या 4 वर्ष B.Pharm / नर्सिंग',
      specializations: [
        CareerSpecializationCopy(
          name: 'MBBS (चिकित्सक व सर्जन)',
          focus: 'अस्पताल में रोग पहचान, इलाज और आगे MD/MS विशेषज्ञता।',
          roles: 'जनरल फिजिशियन, बाल रोग विशेषज्ञ, सर्जन',
        ),
        CareerSpecializationCopy(
          name: 'BDS (दंत चिकित्सा)',
          focus: 'दंत स्वास्थ्य और क्लिनिकल डेंटल सर्जरी।',
          roles: 'डेंटल सर्जन, ऑर्थोडॉन्टिस्ट',
        ),
        CareerSpecializationCopy(
          name: 'BAMS / BHMS (आयुष)',
          focus: 'आयुर्वेदिक और समग्र भारतीय चिकित्सा पद्धति।',
          roles: 'आयुर्वेद डॉक्टर, वेलनेस विशेषज्ञ',
        ),
        CareerSpecializationCopy(
          name: 'B.Pharm और बायोटेक',
          focus: 'दवा निर्माण, वैक्सीन परीक्षण और क्लिनिकल रिसर्च।',
          roles: 'फार्माकोलॉजिस्ट, क्लिनिकल रिसर्च एसोसिएट',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🎖️',
      title: 'NDA और रक्षा सेवा',
      summary: 'अनुशासन, नेतृत्व, उड्डयन, तकनीक और टीमवर्क के साथ देश की सेवा करें।',
      tags: ['गणित + GAT', 'UPSC NDA व SSB', 'थल / वायु / नौसेना'],
      entranceInfo: 'UPSC NDA लिखित परीक्षा (गणित + GAT) और 5-दिवसीय SSB इंटरव्यू',
      timeline: 'NDA खडकवासला में 3 वर्ष + 1 वर्ष सेवा अकादमी प्रशिक्षण',
      specializations: [
        CareerSpecializationCopy(
          name: 'आर्मी विंग (थल सेना)',
          focus: 'इन्फैंट्री, आर्टिलरी और मैदानी नेतृत्व।',
          roles: 'कमीशंड आर्मी ऑफिसर',
        ),
        CareerSpecializationCopy(
          name: 'एयर फ़ोर्स विंग (फ्लाइंग व टेक)',
          focus: 'पायलट और तकनीकी शाखा के लिए 12वीं में भौतिकी व गणित आवश्यक।',
          roles: 'IAF पायलट, एरोनॉटिकल इंजीनियर',
        ),
        CareerSpecializationCopy(
          name: 'नौसेना अकादमी',
          focus: 'जहाज़, पनडुब्बी और मरीन इंजीनियरिंग के लिए भौतिकी व गणित।',
          roles: 'भारतीय नौसेना अधिकारी',
        ),
        CareerSpecializationCopy(
          name: 'सिग्नल्स और साइबर रक्षा',
          focus: 'सैटेलाइट संचार, रडार नेटवर्क और साइबर सुरक्षा।',
          roles: 'डिफेंस सिग्नल्स व साइबर विशेषज्ञ',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🌱',
      title: 'एग्री-टेक और डिज़ाइन',
      summary: 'ग्रामीण प्रभाव, सौर ऊर्जा और मानव-केंद्रित डिज़ाइन से सरल उपकरण बनाएँ।',
      tags: ['कोई भी स्ट्रीम + डिज़ाइन', 'UCEED / NID / ITI', 'B.Des / डिप्लोमा'],
      entranceInfo: 'UCEED, NID DAT, राज्य डिज़ाइन व पॉलिटेक्निक / ITI प्रवेश',
      timeline: '4 वर्ष B.Des / B.Tech या 2–3 वर्ष ITI / डिप्लोमा',
      specializations: [
        CareerSpecializationCopy(
          name: 'प्रोडक्ट और UX डिज़ाइन',
          focus: 'उपयोग में आसान मोबाइल ऐप और सरल उपकरण डिज़ाइन करना।',
          roles: 'प्रोडक्ट डिज़ाइनर, UX रिसर्चर',
        ),
        CareerSpecializationCopy(
          name: 'स्मार्ट एग्री-टेक',
          focus: 'मिट्टी सेंसर, ड्रिप सिंचाई और कृषि सलाह ऐप।',
          roles: 'एग्री-टेक विशेषज्ञ',
        ),
        CareerSpecializationCopy(
          name: 'क्लीन एनर्जी और सोलर',
          focus: 'सोलर माइक्रो-ग्रिड, EV चार्जिंग और बैटरी रखरखाव।',
          roles: 'सोलर ग्रिड तकनीशियन',
        ),
      ],
    ),
  ];

  static const QuizQuestionCopy _rootHi = QuizQuestionCopy(
    question: 'कौन-सी बड़ी दुनिया आपकी जिज्ञासा को सबसे पहले खींचती है?',
    options: [
      QuizOptionCopy(emoji: '⚙️', label: 'इंजीनियरिंग, AI व टेक', trackIndex: 0),
      QuizOptionCopy(emoji: '🩺', label: 'डॉक्टर और मेडिकल', trackIndex: 1),
      QuizOptionCopy(emoji: '🎖️', label: 'NDA और रक्षा सेवा', trackIndex: 2),
      QuizOptionCopy(emoji: '🌱', label: 'एग्री-टेक व डिज़ाइन', trackIndex: 3),
    ],
  );

  static const List<List<QuizQuestionCopy>> _followUpsHi = [
    [
      QuizQuestionCopy(
        question: 'इंजीनियरिंग की कौन-सी शाखा सबसे रोमांचक लगती है?',
        options: [
          QuizOptionCopy(emoji: '🤖', label: 'AI-DS और डेटा साइंस', trackIndex: 0),
          QuizOptionCopy(emoji: '🧠', label: 'मशीन लर्निंग (ML)', trackIndex: 0),
          QuizOptionCopy(emoji: '🔌', label: 'ECE और माइक्रोचिप', trackIndex: 0),
          QuizOptionCopy(emoji: '🏗️', label: 'मैकेनिकल व सिविल', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'कॉलेज में आप क्या बनाना पसंद करेंगे?',
        options: [
          QuizOptionCopy(emoji: '📊', label: 'स्मार्ट डेटा डैशबोर्ड', trackIndex: 0),
          QuizOptionCopy(emoji: '🤖', label: 'आवाज़ या विज़न AI', trackIndex: 0),
          QuizOptionCopy(emoji: '📡', label: 'IoT सेंसर हार्डवेयर', trackIndex: 0),
          QuizOptionCopy(emoji: '🚗', label: 'EV और क्लीन मशीनें', trackIndex: 3),
        ],
      ),
      QuizQuestionCopy(
        question: '10वीं/12वीं के बाद कौन-सा रास्ता सही लगता है?',
        options: [
          QuizOptionCopy(emoji: '🎯', label: 'JEE / CET → B.Tech', trackIndex: 0),
          QuizOptionCopy(emoji: '🛠️', label: '3-वर्षीय पॉलिटेक्निक', trackIndex: 0),
          QuizOptionCopy(emoji: '💻', label: 'कोडिंग + AI प्रोजेक्ट्स', trackIndex: 0),
          QuizOptionCopy(emoji: '🎖️', label: 'रक्षा तकनीक (TES/NDA)', trackIndex: 2),
        ],
      ),
    ],
    [
      QuizQuestionCopy(
        question: 'मेडिकल क्षेत्र का कौन-सा हिस्सा आपको पसंद है?',
        options: [
          QuizOptionCopy(emoji: '🩺', label: 'MBBS डॉक्टर व क्लिनिक', trackIndex: 1),
          QuizOptionCopy(emoji: '🦷', label: 'BDS डेंटल सर्जरी', trackIndex: 1),
          QuizOptionCopy(emoji: '🌿', label: 'BAMS / आयुष चिकित्सा', trackIndex: 1),
          QuizOptionCopy(emoji: '💊', label: 'फार्मेसी व लैब रिसर्च', trackIndex: 1),
        ],
      ),
      QuizQuestionCopy(
        question: 'जीवविज्ञान का कौन-सा विषय पढ़ना अच्छा लगता है?',
        options: [
          QuizOptionCopy(emoji: '❤️', label: 'मानव शरीर और अंग', trackIndex: 1),
          QuizOptionCopy(emoji: '🧬', label: 'कोशिकाएँ व आनुवंशिकी', trackIndex: 1),
          QuizOptionCopy(emoji: '🧪', label: 'दवाएँ कैसे काम करती हैं', trackIndex: 1),
          QuizOptionCopy(emoji: '📈', label: 'क्लिनिक हेल्थ डेटा', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'पढ़ाई के समय को लेकर आप क्या सोचते हैं?',
        options: [
          QuizOptionCopy(emoji: '📚', label: 'NEET + MBBS के लिए तैयार', trackIndex: 1),
          QuizOptionCopy(emoji: '🏥', label: '4-वर्षीय नर्सिंग / संबद्ध', trackIndex: 1),
          QuizOptionCopy(emoji: '🔬', label: 'B.Pharm / बायोटेक लैब', trackIndex: 1),
          QuizOptionCopy(emoji: '🌱', label: 'ग्रामीण हेल्थ डिज़ाइन', trackIndex: 3),
        ],
      ),
    ],
    [
      QuizQuestionCopy(
        question: 'NDA की कौन-सी विंग आपको सबसे अधिक प्रेरित करती है?',
        options: [
          QuizOptionCopy(emoji: '🪖', label: 'थल सेना (Army Wing)', trackIndex: 2),
          QuizOptionCopy(emoji: '✈️', label: 'वायु सेना (Air Force)', trackIndex: 2),
          QuizOptionCopy(emoji: '⚓', label: 'नौसेना (Naval Academy)', trackIndex: 2),
          QuizOptionCopy(emoji: '📡', label: 'सिग्नल्स व साइबर रक्षा', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'कौन-सी दिनचर्या आपको रोमांचक लगती है?',
        options: [
          QuizOptionCopy(emoji: '🏃', label: 'सुबह PT और टीमवर्क', trackIndex: 2),
          QuizOptionCopy(emoji: '🧭', label: 'नक्शे, रणनीति व नेतृत्व', trackIndex: 2),
          QuizOptionCopy(emoji: '📐', label: 'गणित व उड्डयन तकनीक', trackIndex: 2),
          QuizOptionCopy(emoji: '🔧', label: 'फील्ड इंजीनियरिंग कार्य', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'NDA के लिए पहले किस पर ध्यान देंगे?',
        options: [
          QuizOptionCopy(emoji: '📝', label: 'NDA गणित + GAT परीक्षा', trackIndex: 2),
          QuizOptionCopy(emoji: '🗣️', label: 'SSB संवाद व स्पष्टता', trackIndex: 2),
          QuizOptionCopy(emoji: '💪', label: 'फिटनेस और NCC अभ्यास', trackIndex: 2),
          QuizOptionCopy(emoji: '🩺', label: 'AFMC मेडिकल रास्ता', trackIndex: 1),
        ],
      ),
    ],
    [
      QuizQuestionCopy(
        question: 'इनमें से कौन-सा व्यावहारिक क्षेत्र पहले भाता है?',
        options: [
          QuizOptionCopy(emoji: '🎨', label: 'प्रोडक्ट व UX डिज़ाइन', trackIndex: 3),
          QuizOptionCopy(emoji: '🚜', label: 'स्मार्ट एग्री-टेक', trackIndex: 3),
          QuizOptionCopy(emoji: '☀️', label: 'क्लीन सोलर एनर्जी', trackIndex: 3),
          QuizOptionCopy(emoji: '🤖', label: 'ग्रामीण ऐप्स के लिए AI', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'रोज़मर्रा की समस्या कैसे हल करना पसंद है?',
        options: [
          QuizOptionCopy(emoji: '✏️', label: 'सरल आइडिया स्केच करना', trackIndex: 3),
          QuizOptionCopy(emoji: '🌾', label: 'खेतों पर प्रत्यक्ष परखना', trackIndex: 3),
          QuizOptionCopy(emoji: '⚡', label: 'सोलर सेटअप जोड़ना', trackIndex: 3),
          QuizOptionCopy(emoji: '📊', label: 'सेंसर डेटा पढ़ना', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'कौन-सा कॉलेज या कौशल मार्ग बेहतर लगता है?',
        options: [
          QuizOptionCopy(emoji: '🏛️', label: 'UCEED / NID → B.Des', trackIndex: 3),
          QuizOptionCopy(emoji: '🔧', label: 'ITI / पॉलिटेक्निक सोलर', trackIndex: 3),
          QuizOptionCopy(emoji: '🌱', label: 'B.Sc कृषि + टेक', trackIndex: 3),
          QuizOptionCopy(emoji: '⚙️', label: 'B.Tech इंजीनियरिंग', trackIndex: 0),
        ],
      ),
    ],
  ];

  static const List<List<RoadmapStepCopy>> _roadmapsHi = [
    [
      RoadmapStepCopy(
        title: 'इंजीनियरिंग शाखा चुनें',
        description: 'AI-DS, ML, डेटा साइंस, ECE, CSE और मैकेनिकल समझें।',
        xpLabel: '+15 XP',
        activityPrompt: 'कौन-सी शाखा AI मॉडल और स्मार्ट ऐप बनाती है?',
        activityOptions: ['AI-DS और ML', 'केवल पेंटिंग'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'ECE बनाम CSE जानें',
        description: 'ECE चिप्स व 5G सेंसर बनाता है; CSE व AI-DS सॉफ्टवेयर व डेटा मॉडल।',
        xpLabel: '+15 XP',
        activityPrompt: 'एम्बेडेड माइक्रोचिप और IoT बोर्ड कौन डिज़ाइन करता है?',
        activityOptions: ['ECE इंजीनियर', 'केवल किताब संपादक'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'JEE, CET व पॉलिटेक्निक समझें',
        description: '12वीं PCM के बाद 4-वर्षीय B.Tech और 10वीं के बाद डिप्लोमा।',
        xpLabel: '+15 XP',
        activityPrompt: 'B.Tech के लिए 11वीं–12वीं में कौन-से विषय चाहिए?',
        activityOptions: ['भौतिकी, रसायन व गणित', 'केवल इतिहास'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'मिनी AI-DS डेटा पहेली',
        description: 'मौसम के 200 रिकॉर्ड में कुछ तापमान गायब हैं।',
        xpLabel: '+15 XP',
        activityPrompt: 'ML चलाने से पहले डेटा साइंटिस्ट को क्या करना चाहिए?',
        activityOptions: ['गायब डेटा साफ़ करना', 'अंदाज़े से संख्या भरना'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: '1 छोटा वीकेंड प्रोजेक्ट बनाएँ',
        description: 'नोटबुक स्केच, पायथन स्क्रिप्ट या LED सर्किट से शुरू करें।',
        xpLabel: '+15 XP',
        activityPrompt: 'इंजीनियरिंग इंटरव्यू में सबसे ज़्यादा क्या काम आता है?',
        activityOptions: ['असली मिनी-प्रोजेक्ट्स', 'बिना अभ्यास'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'इंजीनियरिंग संवाद गाइड सहेजें',
        description: 'कॉलेज फीस, शाखाओं (AI-DS/ECE/CSE) और छात्रवृत्ति की तुलना।',
        xpLabel: '+15 XP',
        activityPrompt: 'सही शाखा चुनने में क्या मदद करता है?',
        activityOptions: ['रुचि + छोटे प्रोजेक्ट्स', 'अंधाधुंध नकल'],
        correctOptionIndex: 0,
      ),
    ],
    [
      RoadmapStepCopy(
        title: 'मेडिकल करियर विकल्प देखें',
        description: 'MBBS, BDS, BAMS, B.Pharm और नर्सिंग की तुलना करें।',
        xpLabel: '+15 XP',
        activityPrompt: 'मेडिकल और फार्मा के लिए कौन-सा विषय समूह चाहिए?',
        activityOptions: ['भौतिकी, रसायन व जीवविज्ञान', 'केवल कॉमर्स'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'NEET-UG पैटर्न समझें',
        description: 'NEET में NCERT भौतिकी, रसायन और जीवविज्ञान (720 अंक) आते हैं।',
        xpLabel: '+15 XP',
        activityPrompt: 'NEET जीवविज्ञान की मुख्य किताब कौन-सी है?',
        activityOptions: ['NCERT कक्षा 11 व 12', 'कोई कहानी किताब'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'ग्रामीण डॉक्टर की कहानी पढ़ें',
        description: 'डॉ. मीरा क्लिनिक चेकलिस्ट से मौसमी बुखार की समय पर पहचान करती हैं।',
        xpLabel: '+15 XP',
        activityPrompt: 'डॉक्टर को शांत इलाज करने में क्या मदद करता है?',
        activityOptions: ['ध्यान से सुनना व नोट्स', 'जल्दबाज़ी करना'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'क्लिनिक बनाम फार्मा लैब',
        description: 'MBBS मरीज़ों का इलाज करता है; B.Pharm सुरक्षित दवाएँ बनाता व परखता है।',
        xpLabel: '+15 XP',
        activityPrompt: 'लैब में नई दवाओं की सुरक्षा कौन परखता है?',
        activityOptions: ['फार्माकोलॉजिस्ट / B.Pharm', 'सिविल आर्किटेक्ट'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'मिनी क्लिनिक प्राथमिकता जाँच',
        description: 'दो मरीज़ आए: एक को हल्की सर्दी, दूसरे को तेज़ बुखार व पानी की कमी।',
        xpLabel: '+15 XP',
        activityPrompt: 'क्लिनिक में पहले किसे देखना चाहिए?',
        activityOptions: ['तेज़ बुखार व पानी की कमी', 'किसी को नहीं'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'मेडिकल परिवार गाइड सहेजें',
        description: 'सरकारी बनाम निजी सीट फीस और वैकल्पिक हेल्थ डिग्री सारांश।',
        xpLabel: '+15 XP',
        activityPrompt: 'NEET के साथ B.Pharm या नर्सिंग क्यों रखें?',
        activityOptions: ['मजबूत वैकल्पिक हेल्थ करियर', 'कोई कारण नहीं'],
        correctOptionIndex: 0,
      ),
    ],
    [
      RoadmapStepCopy(
        title: 'NDA के 3 विंग जानें',
        description: 'आर्मी, नेवी और एयर फ़ोर्स NDA खडकवासला में साथ प्रशिक्षण लेते हैं।',
        xpLabel: '+15 XP',
        activityPrompt: 'NDA में कैडेट्स का चयन किस परीक्षा से होता है?',
        activityOptions: ['UPSC NDA + SSB', 'कुकिंग प्रतियोगिता'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'एयर फ़ोर्स व नेवी विषय जाँचें',
        description: 'आर्मी में कोई भी स्ट्रीम चलती है; एयर फ़ोर्स व नेवी के लिए भौतिकी व गणित ज़रूरी है।',
        xpLabel: '+15 XP',
        activityPrompt: 'NDA एयर फ़ोर्स विंग के लिए कौन-से विषय अनिवार्य हैं?',
        activityOptions: ['भौतिकी और गणित', 'केवल चित्रकला'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: '5-दिवसीय SSB समझें',
        description: 'SSB टीमवर्क, साहस और स्पष्ट सोच जैसे ऑफिसर गुण परखता है।',
        xpLabel: '+15 XP',
        activityPrompt: 'SSB ग्रुप टास्क में सबसे ज़्यादा क्या मायने रखता है?',
        activityOptions: ['ईमानदार टीमवर्क व शांत नेतृत्व', 'दूसरों पर चिल्लाना'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'UPSC गणित + GAT योजना',
        description: 'पेपर 1 गणित (300 अंक) और पेपर 2 अंग्रेज़ी व सामान्य योग्यता (600 अंक)।',
        xpLabel: '+15 XP',
        activityPrompt: 'पेपर 1 गणित की तैयारी कैसे करनी चाहिए?',
        activityOptions: ['रोज़ समयबद्ध NCERT अभ्यास', 'गणित छोड़ देना'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'दैनिक फिटनेस आदत बनाएँ',
        description: 'दौड़, पुश-अप्स और खेल अकादमी जीवन के लिए स्टैमिना बनाते हैं।',
        xpLabel: '+15 XP',
        activityPrompt: 'NDA स्टैमिना सबसे अच्छा किससे बनता है?',
        activityOptions: ['रोज़ 30 मिनट दौड़ व व्यायाम', 'पूरे हफ्ते बैठे रहना'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'NDA चेकलिस्ट सहेजें',
        description: 'आयु सीमा (16.5–19.5 वर्ष), मेडिकल मानक और NCC प्रवेश नोट्स।',
        xpLabel: '+15 XP',
        activityPrompt: 'NDA प्रवेश की आयु सीमा क्या है?',
        activityOptions: ['16.5 से 19.5 वर्ष', '35 से 45 वर्ष'],
        correctOptionIndex: 0,
      ),
    ],
    [
      RoadmapStepCopy(
        title: 'डिज़ाइन व ग्रामीण टेक जानें',
        description: 'देखें UX, प्रोडक्ट डिज़ाइन, सोलर और एग्री-टेक कैसे जीवन सुधारते हैं।',
        xpLabel: '+15 XP',
        activityPrompt: 'एग्री-टेक डिज़ाइन के लिए कौन-सा मेल सबसे अच्छा है?',
        activityOptions: ['जीवविज्ञान + डिज़ाइन', 'सिर्फ तारीखें रटना'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: '3 विषय संबंध देखें',
        description: 'देखा कि जीवविज्ञान, सोलर और डिज़ाइन कैसे जुड़ते हैं।',
        xpLabel: '+15 XP',
        activityPrompt: 'डिज़ाइन विज्ञान के विचार की कैसे मदद करता है?',
        activityOptions: ['उपयोग आसान बनाता है', 'काम कठिन बनाता है'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: '1 करियर कहानी देखें',
        description: 'नाशिक की प्रिया ने गाँव के किसानों के साथ कम खर्च वाला जल-मापक परखा।',
        xpLabel: '+15 XP',
        activityPrompt: 'प्रिया ने किसानों के साथ सबसे पहले क्या परखा?',
        activityOptions: ['एक सरल नमी डायल', '40 पन्नों की किताब'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'डिप्लोमा बनाम B.Des',
        description: 'UCEED/NID 4-वर्षीय B.Des और 2–3 वर्षीय पॉलिटेक्निक/ITI मार्ग।',
        xpLabel: '+15 XP',
        activityPrompt: 'IIT/NID डिज़ाइन डिग्री किस परीक्षा से मिलती है?',
        activityOptions: ['UCEED व NID DAT', 'ड्राइविंग टेस्ट'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'मिनी मिट्टी-सेंसर पहेली',
        description: 'किसान बिना ऐप खोले जानना चाहते हैं कि मिट्टी सूखी है या नहीं।',
        xpLabel: '+15 XP',
        activityPrompt: 'तेज़ धूप में कौन-सा संकेत सबसे साफ दिखेगा?',
        activityOptions: ['नारंगी लाइट + बीप आवाज़', 'छोटा हल्का अक्षर'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'परिवार संवाद गाइड सहेजें',
        description: 'माता-पिता के साथ शांत चर्चा के लिए एक पेज सारांश।',
        xpLabel: '+15 XP',
        activityPrompt: 'घर पर बात करना किससे आसान होता है?',
        activityOptions: ['फीस व कॉलेज दिखाना', 'परीक्षा तक टालना'],
        correctOptionIndex: 0,
      ),
    ],
  ];

  // ---------------------------------------------------------------------------
  // MARATHI
  // ---------------------------------------------------------------------------

  static const List<CareerTrackCopy> _tracksMr = [
    CareerTrackCopy(
      emoji: '⚙️',
      title: 'इंजिनिअरिंग आणि टेक',
      summary: 'स्मार्ट AI प्रणाली, सॉफ्टवेअर, मायक्रोचिप्स, यंत्रे आणि आधुनिक पायाभूत सुविधा घडवा.',
      tags: ['PCM (भौतिक, रसायन, गणित)', 'JEE / MHT-CET', 'B.Tech / डिप्लोमा'],
      entranceInfo: 'JEE Main, JEE Advanced, MHT-CET, किंवा पॉलिटेक्निक',
      timeline: '4 वर्षे B.Tech / B.E. किंवा 10 वी नंतर 3 वर्षे डिप्लोमा',
      specializations: [
        CareerSpecializationCopy(
          name: 'AI-DS (AI व डेटा सायन्स)',
          focus: 'पायथन, सांख्यिकी आणि AI साधनांनी खऱ्या समस्या सोडवणे.',
          roles: 'AI इंजिनिअर, डेटा विश्लेषक',
        ),
        CareerSpecializationCopy(
          name: 'DS (डेटा सायन्स)',
          focus: 'मोठ्या डेटा मधून उपयुक्त नमुने व माहिती शोधणे.',
          roles: 'डेटा सायंटिस्ट, BI विश्लेषक',
        ),
        CareerSpecializationCopy(
          name: 'ML (मशीन लर्निंग)',
          focus: 'आवाज, चित्र व आरोग्यासाठी स्मार्ट मॉडेल्स घडवणे.',
          roles: 'ML इंजिनिअर, अप्लाइड AI डेव्हलपर',
        ),
        CareerSpecializationCopy(
          name: 'ECE (इलेक्ट्रॉनिक्स व कम्युनिकेशन)',
          focus: 'सर्किट्स, एम्बेडेड चिप्स, IoT सेन्सर्स आणि 5G नेटवर्क डिझाइन.',
          roles: 'एम्बेडेड इंजिनिअर, VLSI डिझायनर',
        ),
        CareerSpecializationCopy(
          name: 'CSE (कंप्युटर सायन्स)',
          focus: 'सॉफ्टवेअर इंजिनिअरिंग, क्लाउड अ‍ॅप्स आणि सायबर सुरक्षा.',
          roles: 'सॉफ्टवेअर इंजिनिअर, क्लाउड आर्किटेक्ट',
        ),
        CareerSpecializationCopy(
          name: 'मेकॅनिकल आणि सिव्हिल',
          focus: 'EV वाहने, रोबोटिक्स, हरित इमारती व स्मार्ट पूल.',
          roles: 'डिझाइन इंजिनिअर, EV सिस्टम इंजिनिअर',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🩺',
      title: 'डॉक्टर आणि मेडिकल',
      summary: 'रुग्णांची सेवा करा, रोगांचे निदान करा आणि नवीन औषधांवर संशोधन करा.',
      tags: ['PCB (भौतिक, रसायन, जीवशास्त्र)', 'NEET-UG', 'MBBS / BDS / BAMS / फार्मा'],
      entranceInfo: 'NEET-UG (MBBS/BDS/BAMS), राज्य नर्सिंग व फार्मसी CET',
      timeline: '5.5 वर्षे MBBS (इंटर्नशिपसह) किंवा 4 वर्षे B.Pharm / नर्सिंग',
      specializations: [
        CareerSpecializationCopy(
          name: 'MBBS (वैद्यकीय तज्ज्ञ व सर्जन)',
          focus: 'रुग्णालयातील निदान, उपचार आणि पुढे MD/MS विशेषज्ञता.',
          roles: 'जनरल फिजिशियन, बालरोगतज्ज्ञ, सर्जन',
        ),
        CareerSpecializationCopy(
          name: 'BDS (दंत शस्त्रक्रिया)',
          focus: 'दातांचे आरोग्य व क्लिनिकल डेंटल उपचार.',
          roles: 'डेंटल सर्जन, ऑर्थोडॉन्टिस्ट',
        ),
        CareerSpecializationCopy(
          name: 'BAMS / BHMS (आयुष)',
          focus: 'आयुर्वेद आणि भारतीय समग्र वैद्यकीय पद्धती.',
          roles: 'आयुर्वेद डॉक्टर, वेलनेस तज्ज्ञ',
        ),
        CareerSpecializationCopy(
          name: 'B.Pharm आणि बायोटेक',
          focus: 'औषध निर्मिती, लस चाचणी आणि क्लिनिकल संशोधन.',
          roles: 'फार्माकोलॉजिस्ट, क्लिनिकल रिसर्चर',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🎖️',
      title: 'NDA आणि संरक्षण सेवा',
      summary: 'शिस्त, नेतृत्व, विमान उड्डाण, तंत्रज्ञान आणि संघभावनेने देशसेवा करा.',
      tags: ['गणित + GAT', 'UPSC NDA व SSB', 'भूदल / वायुदल / नौदल'],
      entranceInfo: 'UPSC NDA लेखी परीक्षा (गणित + GAT) आणि 5-दिवसीय SSB मुलाखत',
      timeline: 'NDA खडकवासला येथे 3 वर्षे + 1 वर्ष अकादमी प्रशिक्षण',
      specializations: [
        CareerSpecializationCopy(
          name: 'आर्मी विंग (भूदल)',
          focus: 'इन्फंट्री, आर्टिलरी आणि प्रत्यक्ष मैदानी नेतृत्व.',
          roles: 'कमिशंड आर्मी ऑफिसर',
        ),
        CareerSpecializationCopy(
          name: 'एअर फोर्स विंग (फ्लाइंग व टेक)',
          focus: 'पायलट व तांत्रिक विभागासाठी 12 वी मध्ये भौतिकशास्त्र व गणित आवश्यक.',
          roles: 'IAF पायलट, एरोनॉटिकल इंजिनिअर',
        ),
        CareerSpecializationCopy(
          name: 'नौदल अकादमी',
          focus: 'जहाजे, पाणबुड्या आणि मरीन इंजिनिअरिंगसाठी भौतिकशास्त्र व गणित.',
          roles: 'भारतीय नौदल अधिकारी',
        ),
        CareerSpecializationCopy(
          name: 'सिग्नल्स व सायबर संरक्षण',
          focus: 'उपग्रह संदेशवहन, रडार जाळे आणि सायबर सुरक्षा.',
          roles: 'डिफेन्स सिग्नल्स व सायबर तज्ज्ञ',
        ),
      ],
    ),
    CareerTrackCopy(
      emoji: '🌱',
      title: 'अ‍ॅग्री-टेक आणि डिझाइन',
      summary: 'ग्रामीण विकास, सौर ऊर्जा आणि सोप्या डिझाइनद्वारे रोजच्या वापराची साधने घडवा.',
      tags: ['कोणतीही शाखा + डिझाइन', 'UCEED / NID / ITI', 'B.Des / डिप्लोमा'],
      entranceInfo: 'UCEED, NID DAT, राज्य डिझाइन आणि पॉलिटेक्निक / ITI प्रवेश',
      timeline: '4 वर्षे B.Des / B.Tech किंवा 2–3 वर्षे ITI / डिप्लोमा',
      specializations: [
        CareerSpecializationCopy(
          name: 'प्रॉडक्ट व UX डिझाइन',
          focus: 'वापरण्यास सोपे मोबाइल अ‍ॅप्स आणि साधने डिझाइन करणे.',
          roles: 'प्रॉडक्ट डिझायनर, UX संशोधक',
        ),
        CareerSpecializationCopy(
          name: 'स्मार्ट अ‍ॅग्री-टेक',
          focus: 'माती सेन्सर, ठिबक सिंचन व शेती सल्ला साधने.',
          roles: 'अ‍ॅग्री-टेक तज्ज्ञ',
        ),
        CareerSpecializationCopy(
          name: 'क्लीन एनर्जी व सोलर',
          focus: 'सौर मायक्रो-ग्रिड, EV चार्जिंग व बॅटरी देखभाल.',
          roles: 'सोलर ग्रिड तंत्रज्ञ',
        ),
      ],
    ),
  ];

  static const QuizQuestionCopy _rootMr = QuizQuestionCopy(
    question: 'कोणते मोठे क्षेत्र तुमचे कुतूहल सर्वात आधी वेधून घेते?',
    options: [
      QuizOptionCopy(emoji: '⚙️', label: 'इंजिनिअरिंग, AI व टेक', trackIndex: 0),
      QuizOptionCopy(emoji: '🩺', label: 'डॉक्टर आणि मेडिकल', trackIndex: 1),
      QuizOptionCopy(emoji: '🎖️', label: 'NDA आणि संरक्षण दल', trackIndex: 2),
      QuizOptionCopy(emoji: '🌱', label: 'अ‍ॅग्री-टेक व डिझाइन', trackIndex: 3),
    ],
  );

  static const List<List<QuizQuestionCopy>> _followUpsMr = [
    [
      QuizQuestionCopy(
        question: 'इंजिनिअरिंगची कोणती शाखा सर्वात आकर्षक वाटते?',
        options: [
          QuizOptionCopy(emoji: '🤖', label: 'AI-DS व डेटा सायन्स', trackIndex: 0),
          QuizOptionCopy(emoji: '🧠', label: 'मशीन लर्निंग (ML)', trackIndex: 0),
          QuizOptionCopy(emoji: '🔌', label: 'ECE आणि मायक्रोचिप्स', trackIndex: 0),
          QuizOptionCopy(emoji: '🏗️', label: 'मेकॅनिकल व सिव्हिल', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'कॉलेजमध्ये तुम्हाला काय बनवायला आवडेल?',
        options: [
          QuizOptionCopy(emoji: '📊', label: 'स्मार्ट डेटा डॅशबोर्ड', trackIndex: 0),
          QuizOptionCopy(emoji: '🤖', label: 'आवाज किंवा व्हिजन AI', trackIndex: 0),
          QuizOptionCopy(emoji: '📡', label: 'IoT सेन्सर हार्डवेअर', trackIndex: 0),
          QuizOptionCopy(emoji: '🚗', label: 'EV आणि हरित यंत्रे', trackIndex: 3),
        ],
      ),
      QuizQuestionCopy(
        question: '10 वी / 12 वी नंतर कोणता मार्ग योग्य वाटतो?',
        options: [
          QuizOptionCopy(emoji: '🎯', label: 'JEE / CET → B.Tech', trackIndex: 0),
          QuizOptionCopy(emoji: '🛠️', label: '3-वर्षीय पॉलिटेक्निक', trackIndex: 0),
          QuizOptionCopy(emoji: '💻', label: 'कोडिंग + AI प्रकल्प', trackIndex: 0),
          QuizOptionCopy(emoji: '🎖️', label: 'संरक्षण टेक (TES/NDA)', trackIndex: 2),
        ],
      ),
    ],
    [
      QuizQuestionCopy(
        question: 'वैद्यकीय क्षेत्रातील कोणता भाग जास्त आवडतो?',
        options: [
          QuizOptionCopy(emoji: '🩺', label: 'MBBS डॉक्टर व दवाखाना', trackIndex: 1),
          QuizOptionCopy(emoji: '🦷', label: 'BDS दंत शस्त्रक्रिया', trackIndex: 1),
          QuizOptionCopy(emoji: '🌿', label: 'BAMS / आयुष उपचार', trackIndex: 1),
          QuizOptionCopy(emoji: '💊', label: 'फार्मसी व लॅब संशोधन', trackIndex: 1),
        ],
      ),
      QuizQuestionCopy(
        question: 'जीवशास्त्रातील कोणता विषय वाचायला आवडतो?',
        options: [
          QuizOptionCopy(emoji: '❤️', label: 'मानवी शरीर आणि अवयव', trackIndex: 1),
          QuizOptionCopy(emoji: '🧬', label: 'पेशी आणि आनुवंशिकता', trackIndex: 1),
          QuizOptionCopy(emoji: '🧪', label: 'औषधे कशी काम करतात', trackIndex: 1),
          QuizOptionCopy(emoji: '📈', label: 'दवाखाना आरोग्य डेटा', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'शिक्षण कालावधीबद्दल तुमचे मत काय?',
        options: [
          QuizOptionCopy(emoji: '📚', label: 'NEET + MBBS साठी तयार', trackIndex: 1),
          QuizOptionCopy(emoji: '🏥', label: '4-वर्षीय नर्सिंग / संलग्न', trackIndex: 1),
          QuizOptionCopy(emoji: '🔬', label: 'B.Pharm / बायोटेक लॅब', trackIndex: 1),
          QuizOptionCopy(emoji: '🌱', label: 'ग्रामीण आरोग्य डिझाइन', trackIndex: 3),
        ],
      ),
    ],
    [
      QuizQuestionCopy(
        question: 'NDA मधील कोणती शाखा तुम्हाला सर्वाधिक प्रेरित करते?',
        options: [
          QuizOptionCopy(emoji: '🪖', label: 'भूदल (Army Wing)', trackIndex: 2),
          QuizOptionCopy(emoji: '✈️', label: 'वायुदल (Air Force)', trackIndex: 2),
          QuizOptionCopy(emoji: '⚓', label: 'नौदल (Naval Academy)', trackIndex: 2),
          QuizOptionCopy(emoji: '📡', label: 'सिग्नल्स व सायबर सुरक्षा', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'कोणती दैनंदिनी तुम्हाला उत्साहवर्धक वाटते?',
        options: [
          QuizOptionCopy(emoji: '🏃', label: 'सकाळी PT आणि संघकार्य', trackIndex: 2),
          QuizOptionCopy(emoji: '🧭', label: 'नकाशे, रणनीती व नेतृत्व', trackIndex: 2),
          QuizOptionCopy(emoji: '📐', label: 'गणित व विमान तंत्रज्ञान', trackIndex: 2),
          QuizOptionCopy(emoji: '🔧', label: 'मैदानी इंजिनिअरिंग काम', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'NDA साठी आधी कशावर लक्ष द्याल?',
        options: [
          QuizOptionCopy(emoji: '📝', label: 'NDA गणित + GAT परीक्षा', trackIndex: 2),
          QuizOptionCopy(emoji: '🗣️', label: 'SSB संवाद व स्पष्टता', trackIndex: 2),
          QuizOptionCopy(emoji: '💪', label: 'फिटनेस आणि NCC सराव', trackIndex: 2),
          QuizOptionCopy(emoji: '🩺', label: 'AFMC मेडिकल मार्ग', trackIndex: 1),
        ],
      ),
    ],
    [
      QuizQuestionCopy(
        question: 'खालीलपैकी कोणते प्रात्यक्षिक क्षेत्र आधी आवडते?',
        options: [
          QuizOptionCopy(emoji: '🎨', label: 'प्रॉडक्ट व UX डिझाइन', trackIndex: 3),
          QuizOptionCopy(emoji: '🚜', label: 'स्मार्ट अ‍ॅग्री-टेक', trackIndex: 3),
          QuizOptionCopy(emoji: '☀️', label: 'क्लीन सोलर एनर्जी', trackIndex: 3),
          QuizOptionCopy(emoji: '🤖', label: 'ग्रामीण अ‍ॅप्ससाठी AI', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'रोजची समस्या तुम्हाला कशी सोडवायला आवडते?',
        options: [
          QuizOptionCopy(emoji: '✏️', label: 'सोप्या कल्पना रेखाटणे', trackIndex: 3),
          QuizOptionCopy(emoji: '🌾', label: 'शेतावर प्रत्यक्ष तपासणे', trackIndex: 3),
          QuizOptionCopy(emoji: '⚡', label: 'सोलर जोडणी करणे', trackIndex: 3),
          QuizOptionCopy(emoji: '📊', label: 'सेन्सर डेटा वाचणे', trackIndex: 0),
        ],
      ),
      QuizQuestionCopy(
        question: 'कोणते कॉलेज किंवा कौशल्य मार्ग उत्तम वाटतो?',
        options: [
          QuizOptionCopy(emoji: '🏛️', label: 'UCEED / NID → B.Des', trackIndex: 3),
          QuizOptionCopy(emoji: '🔧', label: 'ITI / पॉलिटेक्निक सोलर', trackIndex: 3),
          QuizOptionCopy(emoji: '🌱', label: 'B.Sc कृषी + टेक', trackIndex: 3),
          QuizOptionCopy(emoji: '⚙️', label: 'B.Tech इंजिनिअरिंग', trackIndex: 0),
        ],
      ),
    ],
  ];

  static const List<List<RoadmapStepCopy>> _roadmapsMr = [
    [
      RoadmapStepCopy(
        title: 'इंजिनिअरिंग शाखा निवडा',
        description: 'AI-DS, ML, डेटा सायन्स, ECE, CSE व मेकॅनिकल पहा.',
        xpLabel: '+15 XP',
        activityPrompt: 'कोणती शाखा AI मॉडेल्स व स्मार्ट अ‍ॅप्स बनवते?',
        activityOptions: ['AI-DS आणि ML', 'फक्त चित्र रंगवणे'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'ECE विरुद्ध CSE समजून घ्या',
        description: 'ECE चिप्स व 5G सेन्सर बनवते; CSE व AI-DS सॉफ्टवेअर व डेटा मॉडेल्स.',
        xpLabel: '+15 XP',
        activityPrompt: 'एम्बेडेड मायक्रोचिप्स व IoT बोर्ड कोण डिझाइन करतो?',
        activityOptions: ['ECE इंजिनिअर', 'फक्त पुस्तक संपादक'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'JEE, CET व पॉलिटेक्निक तुलना',
        description: '12 वी PCM नंतर 4-वर्षीय B.Tech आणि 10 वी नंतर 3-वर्षीय डिप्लोमा.',
        xpLabel: '+15 XP',
        activityPrompt: 'B.Tech साठी 11 वी–12 वी मध्ये कोणते विषय लागतात?',
        activityOptions: ['भौतिक, रसायन व गणित', 'फक्त इतिहास'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'मिनी AI-DS डेटा कोडे',
        description: 'हवामान नोंदीतील 200 ओळींपैकी काही तापमान नोंदी गहाळ आहेत.',
        xpLabel: '+15 XP',
        activityPrompt: 'ML मॉडेल प्रशिक्षणाआधी डेटा सायंटिस्टने काय करावे?',
        activityOptions: ['गहाळ नोंदी नीट करणे', 'अंदाजे आकडे टाकणे'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: '1 छोटा वीकेंड प्रकल्प करा',
        description: 'वहीतील रेखाटन, पायथन कोड किंवा LED सर्किटपासून सुरुवात करा.',
        xpLabel: '+15 XP',
        activityPrompt: 'इंजिनिअरिंग मुलाखतीत सर्वात जास्त काय मदत करते?',
        activityOptions: ['प्रत्यक्ष छोटे प्रकल्प', 'सरावाशिवाय जाणे'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'इंजिनिअरिंग संवाद मार्गदर्शक',
        description: 'कॉलेज फी, शाखा (AI-DS/ECE/CSE) आणि शिष्यवृत्तीची तुलना.',
        xpLabel: '+15 XP',
        activityPrompt: 'योग्य शाखा कशामुळे ठरते?',
        activityOptions: ['आवड + प्रकल्प अनुभव', 'मित्रांचे अंधानुकरण'],
        correctOptionIndex: 0,
      ),
    ],
    [
      RoadmapStepCopy(
        title: 'मेडिकल करिअर पर्याय पहा',
        description: 'MBBS, BDS, BAMS, B.Pharm आणि नर्सिंगची तुलना करा.',
        xpLabel: '+15 XP',
        activityPrompt: 'मेडिकल व फार्मसीसाठी कोणते विषय आवश्यक आहेत?',
        activityOptions: ['भौतिक, रसायन व जीवशास्त्र', 'फक्त वाणिज्य'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'NEET-UG रचना समजून घ्या',
        description: 'NEET मध्ये NCERT भौतिक, रसायन व जीवशास्त्र (720 गुण) असते.',
        xpLabel: '+15 XP',
        activityPrompt: 'NEET जीवशास्त्राचा मुख्य आधार कोणता?',
        activityOptions: ['NCERT इयत्ता 11 व 12', 'गोष्टींचे पुस्तक'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'ग्रामीण डॉक्टर अनुभव वाचा',
        description: 'डॉ. मीरा क्लिनिक तपासणी यादीतून हंगामी ताप लवकर ओळखतात.',
        xpLabel: '+15 XP',
        activityPrompt: 'डॉक्टरांना शांतपणे उपचार करण्यास काय मदत करते?',
        activityOptions: ['ऐकणे व स्पष्ट नोंदी', 'घाई करणे'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'क्लिनिक विरुद्ध फार्मा लॅब',
        description: 'MBBS थेट उपचार करते; B.Pharm सुरक्षित औषधे विकसित व तपासते.',
        xpLabel: '+15 XP',
        activityPrompt: 'प्रयोगशाळेत नवीन औषधांची सुरक्षितता कोण तपासते?',
        activityOptions: ['फार्माकोलॉजिस्ट / B.Pharm', 'पूल वास्तुविशारद'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'दवाखाना प्राधान्य कोडे',
        description: 'दोन रुग्ण आले: एकाला सौम्य सर्दी, दुसऱ्याला तीव्र ताप व पाणी कमतरता.',
        xpLabel: '+15 XP',
        activityPrompt: 'दवाखान्यात आधी कोणाला तपासावे?',
        activityOptions: ['तीव्र ताप व पाणी कमतरता', 'कोणालाच नाही'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'मेडिकल कुटुंब मार्गदर्शक जतन करा',
        description: 'शासकीय व खाजगी जागांची फी आणि पर्यायी आरोग्य पदव्या.',
        xpLabel: '+15 XP',
        activityPrompt: 'NEET सोबत B.Pharm किंवा नर्सिंग का ठेवावे?',
        activityOptions: ['मजबूत पर्यायी आरोग्य करिअर', 'काहीच कारण नाही'],
        correctOptionIndex: 0,
      ),
    ],
    [
      RoadmapStepCopy(
        title: 'NDA चे 3 विभाग पहा',
        description: 'भूदल, नौदल आणि वायुदल NDA खडकवासला येथे एकत्र प्रशिक्षण घेतात.',
        xpLabel: '+15 XP',
        activityPrompt: 'NDA मध्ये प्रवेश कोणत्या परीक्षेद्वारे होतो?',
        activityOptions: ['UPSC NDA + SSB', 'पाककला स्पर्धा'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'वायुदल व नौदल विषय तपासा',
        description: 'भूदलात कोणतीही शाखा चालते; वायुदल व नौदलासाठी भौतिक व गणित हवे.',
        xpLabel: '+15 XP',
        activityPrompt: 'NDA वायुदलासाठी कोणते विषय आवश्यक आहेत?',
        activityOptions: ['भौतिकशास्त्र व गणित', 'फक्त चित्रकला'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: '5-दिवसीय SSB समजून घ्या',
        description: 'SSB मध्ये संघकार्य, धैर्य व स्पष्ट विचार या अधिकारी गुणांची चाचणी होते.',
        xpLabel: '+15 XP',
        activityPrompt: 'SSB गट कार्यात सर्वात महत्त्वाचे काय असते?',
        activityOptions: ['प्रामाणिक संघकार्य व शांत नेतृत्व', 'इतरांवर ओरडणे'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'UPSC गणित + GAT नियोजन',
        description: 'पेपर 1 गणित (300 गुण) आणि पेपर 2 इंग्रजी व सामान्य क्षमता (600 गुण).',
        xpLabel: '+15 XP',
        activityPrompt: 'पेपर 1 गणिताची तयारी कशी करावी?',
        activityOptions: ['दररोज वेळेनुसार NCERT सराव', 'गणित सोडून देणे'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'रोजच्या फिटनेसची सवय लावा',
        description: 'धावणे, जोर व मैदानी खेळ अकादमी जीवनासाठी दमशक्ती वाढवतात.',
        xpLabel: '+15 XP',
        activityPrompt: 'NDA दमशक्ती कशामुळे वाढते?',
        activityOptions: ['रोज 30 मिनिटे धावणे व व्यायाम', 'आठवडाभर बसून राहणे'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'NDA यादी जतन करा',
        description: 'वयोमर्यादा (16.5–19.5 वर्षे), वैद्यकीय निकष आणि NCC नोंदी.',
        xpLabel: '+15 XP',
        activityPrompt: 'NDA प्रवेशाची वयोमर्यादा काय आहे?',
        activityOptions: ['16.5 ते 19.5 वर्षे', '35 ते 45 वर्षे'],
        correctOptionIndex: 0,
      ),
    ],
    [
      RoadmapStepCopy(
        title: 'डिझाइन व ग्रामीण टेक पहा',
        description: 'UX, प्रॉडक्ट डिझाइन, सोलर व अ‍ॅग्री-टेक जीवन कसे सुधारतात ते पहा.',
        xpLabel: '+15 XP',
        activityPrompt: 'अ‍ॅग्री-टेक डिझाइनसाठी कोणती जोड योग्य आहे?',
        activityOptions: ['जीवशास्त्र + डिझाइन', 'फक्त तारखा पाठ करणे'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: '3 विषयांची जोड पहा',
        description: 'जीवशास्त्र, सोलर आणि डिझाइन एकत्र कसे काम करतात ते पाहिले.',
        xpLabel: '+15 XP',
        activityPrompt: 'डिझाइन विज्ञान कल्पनेला कशी मदत करते?',
        activityOptions: ['वापरणे सोपे करते', 'काम अवघड करते'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: '1 करिअर अनुभव पहा',
        description: 'नाशिकच्या प्रियाने गावातील शेतकऱ्यांसोबत कमी खर्चाचे जल-मापक तपासले.',
        xpLabel: '+15 XP',
        activityPrompt: 'प्रियाने शेतकऱ्यांसोबत आधी काय तपासले?',
        activityOptions: ['एक सोपा ओलावा डायल', '40 पानांचे पुस्तक'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'डिप्लोमा विरुद्ध B.Des',
        description: 'UCEED/NID 4-वर्षीय B.Des आणि 2–3 वर्षीय पॉलिटेक्निक/ITI मार्ग.',
        xpLabel: '+15 XP',
        activityPrompt: 'IIT/NID डिझाइन पदवी कोणत्या परीक्षेतून मिळते?',
        activityOptions: ['UCEED व NID DAT', 'वाहन चाचणी'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'माती-सेन्सर कोडे सोडवा',
        description: 'शेतकऱ्यांना अ‍ॅप न उघडता माती कोरडी असल्याचे कळायला हवे.',
        xpLabel: '+15 XP',
        activityPrompt: 'भर उन्हात कोणता संकेत लगेच दिसेल?',
        activityOptions: ['केशरी दिवा + बीप आवाज', 'बारीक पुसट अक्षर'],
        correctOptionIndex: 0,
      ),
      RoadmapStepCopy(
        title: 'कुटुंब संवाद मार्गदर्शक जतन करा',
        description: 'पालकांशी शांतपणे बोलण्यासाठी एका पानाचा सारांश.',
        xpLabel: '+15 XP',
        activityPrompt: 'घरी करिअरबद्दल बोलणे कशामुळे सोपे होते?',
        activityOptions: ['फी व कॉलेज दाखवणे', 'परीक्षेपर्यंत थांबणे'],
        correctOptionIndex: 0,
      ),
    ],
  ];
}
