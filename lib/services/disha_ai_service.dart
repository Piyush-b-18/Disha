import 'dart:convert';

import 'package:http/http.dart' as http;

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';

class DishaAiReply {
  const DishaAiReply({
    required this.text,
    required this.isLive,
    this.usedFallback = false,
  });

  final String text;
  final bool isLive;
  final bool usedFallback;
}

/// Personalized Disha AI Guide response engine.
///
/// Calls the live Google Gemini API when an API key is configured on
/// [DishaAppState], and automatically falls back to the built-in structured
/// offline guide if no key is set or the network request fails.
class DishaAiService {
  const DishaAiService({this.httpClient});

  final http.Client? httpClient;

  Future<DishaAiReply> ask({
    required String prompt,
    required DishaAppState appState,
    required DishaStrings strings,
    bool simulateThinking = true,
  }) async {
    final matches = appState.computeCareerMatches(strings);
    final topTrack = strings.careerTracks[matches.first.trackIndex];
    final topPct = matches.first.percentage;

    final apiKey = appState.geminiApiKey.trim();
    if (apiKey.isNotEmpty) {
      final liveText = await _askGeminiLive(
        apiKey: apiKey,
        prompt: prompt,
        appState: appState,
        topTrack: topTrack,
        topPct: topPct,
      );
      if (liveText != null && liveText.trim().isNotEmpty) {
        return DishaAiReply(text: liveText.trim(), isLive: true);
      }
      // Graceful offline fallback when Gemini could not be reached.
      final fallbackText = _offlineReply(
        prompt: prompt,
        appState: appState,
        topTrack: topTrack,
        topPct: topPct,
      );
      return DishaAiReply(
        text: fallbackText,
        isLive: false,
        usedFallback: true,
      );
    }

    if (simulateThinking) {
      await Future<void>.delayed(const Duration(milliseconds: 520));
    }

    return DishaAiReply(
      text: _offlineReply(
        prompt: prompt,
        appState: appState,
        topTrack: topTrack,
        topPct: topPct,
      ),
      isLive: false,
    );
  }

  Future<String?> _askGeminiLive({
    required String apiKey,
    required String prompt,
    required DishaAppState appState,
    required CareerTrackCopy topTrack,
    required int topPct,
  }) async {
    final ownsClient = httpClient == null;
    final client = httpClient ?? http.Client();
    try {
      final uri = Uri.https(
        'generativelanguage.googleapis.com',
        '/v1beta/models/gemini-2.5-flash:generateContent',
        {'key': apiKey},
      );

      final langLabel = appState.language.nativeName;
      final branches = topTrack.specializations
          .take(4)
          .map((s) => s.name)
          .join(', ');
      final systemContext =
          'You are Disha AI, a warm, calm Indian student career mentor. '
          'Reply in $langLabel using plain, encouraging words (no jargon, '
          'max 4 short bullet points, under 120 words). '
          'Student profile: name=${appState.userName}, '
          'class=Class ${appState.studentClass}, '
          'topCareer=${topTrack.title} ($topPct% match), '
          'entrance=${topTrack.entranceInfo}, '
          'timeline=${topTrack.timeline}, '
          'branches=$branches, '
          'roadmapStepsDone=${appState.roadmapDoneCount}/6, '
          'totalXp=${appState.totalXp}.';

      final response = await client
          .post(
            uri,
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode({
              'contents': [
                {
                  'role': 'user',
                  'parts': [
                    {'text': '$systemContext\n\nStudent question: $prompt'},
                  ],
                },
              ],
              'generationConfig': {
                'temperature': 0.6,
                'maxOutputTokens': 260,
              },
            }),
          )
          .timeout(const Duration(seconds: 12));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        return null;
      }

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map) return null;
      final candidates = decoded['candidates'];
      if (candidates is! List || candidates.isEmpty) return null;
      final first = candidates.first;
      if (first is! Map) return null;
      final content = first['content'];
      if (content is! Map) return null;
      final parts = content['parts'];
      if (parts is! List || parts.isEmpty) return null;
      final text = parts
          .whereType<Map>()
          .map((p) => p['text'] as String? ?? '')
          .join()
          .trim();
      return text.isEmpty ? null : text;
    } catch (_) {
      return null;
    } finally {
      if (ownsClient) {
        client.close();
      }
    }
  }

  String _offlineReply({
    required String prompt,
    required DishaAppState appState,
    required CareerTrackCopy topTrack,
    required int topPct,
  }) {
    final lower = prompt.toLowerCase();
    final cls = appState.studentClass;
    final name = appState.userName;

    switch (appState.language) {
      case DishaLanguage.en:
        return _replyEn(lower, name, cls, topTrack, topPct, appState);
      case DishaLanguage.hi:
        return _replyHi(lower, name, cls, topTrack, topPct, appState);
      case DishaLanguage.mr:
        return _replyMr(lower, name, cls, topTrack, topPct, appState);
    }
  }

  bool _hasAny(String q, List<String> terms) {
    for (final term in terms) {
      if (q.contains(term)) return true;
    }
    return false;
  }

  String _branchSummary(CareerTrackCopy track) {
    if (track.specializations.isEmpty) return track.tags.join(' • ');
    return track.specializations.take(4).map((s) => s.name).join(', ');
  }

  String _replyEn(
    String q,
    String name,
    int cls,
    CareerTrackCopy topTrack,
    int topPct,
    DishaAppState state,
  ) {
    if (_hasAny(q, ['compare', 'ai-ds', 'ece', 'ml', 'engineering', 'b.tech'])) {
      return 'Quick comparison across top paths, $name:\n'
          '• Engineering (PCM → JEE/CET/Polytechnic): AI-DS & ML build AI models; DS analyses datasets; ECE designs chips & 5G sensors; CSE builds apps.\n'
          '• Doctor (PCB → NEET-UG): MBBS/BDS for clinical care, or B.Pharm & Biotech for medicine labs.\n'
          '• NDA (Maths + GAT + 5-day SSB): Army, Air Force & Navy Wings after Class 12.\n'
          '• Tap Learn or Roadmap in Disha to inspect every branch side by side.';
    }
    if (_hasAny(q, ['doctor', 'medical', 'neet', 'mbbs', 'bams', 'pharma', 'bio'])) {
      return 'Medical & Healthcare paths after Class $cls, $name:\n'
          '• Core stream: Class 11–12 PCB anchored in NCERT Biology, Chemistry & Physics.\n'
          '• Degrees: MBBS (5.5 yrs) & BDS (5 yrs) via NEET-UG, plus BAMS/BHMS, B.Sc Nursing, and B.Pharm.\n'
          '• Next step: Switch Roadmap to Doctor & Medical and complete "Explore Medical careers" (+15 XP).';
    }
    if (_hasAny(q, ['nda', 'defence', 'army', 'navy', 'air force', 'ssb'])) {
      return 'NDA & Defence officer roadmap for Class $cls, $name:\n'
          '• Written exam: UPSC NDA (Class 11–12 Maths + GAT: English, Physics, GK).\n'
          '• Wing tip: Air Force & Naval Wings require Class 12 Physics & Maths; Army Wing accepts any stream.\n'
          '• SSB (5 days): Calm teamwork, clear communication, and steady fitness.\n'
          '• Next step: Switch Roadmap to NDA & Defence to explore all 3 wings.';
    }
    if (_hasAny(q, ['parent', 'home', 'talk'])) {
      return 'Here is a calm way to talk at home, $name:\n'
          '1. Share your top Disha match: ${topTrack.title} ($topPct% match).\n'
          '2. Show entrance & timeline clearly: ${topTrack.entranceInfo} (${topTrack.timeline}).\n'
          '3. Highlight specific branches (${_branchSummary(topTrack)}) and try one 2-minute lesson together.';
    }
    if (_hasAny(q, ['match', 'career', 'path'])) {
      return 'Your strongest match right now is ${topTrack.title} ($topPct%).\n'
          '• Entrance & timeline: ${topTrack.entranceInfo} • ${topTrack.timeline}\n'
          '• Popular branches: ${_branchSummary(topTrack)}\n'
          '• Next milestone: You have finished ${state.roadmapDoneCount} of 6 roadmap steps — open Roadmap to complete the next orange step.';
    }
    if (_hasAny(q, ['skill', 'free', 'start'])) {
      return 'Three free skills you can start today in Class $cls:\n'
          '• Solving 15 minutes of daily logic/NCERT concepts without rushing.\n'
          '• Sketching everyday problem ideas or tiny Python/science notes in a diary.\n'
          '• Completing the 2-minute branch lessons in Disha Learn (+10 XP each).';
    }
    if (_hasAny(q, ['10', 'stream', 'option'])) {
      return 'After Class $cls, you have strong routes open, $name:\n'
          '• Class 11–12 PCM → Engineering (AI-DS, DS, ML, ECE, CSE) or NDA Air Force/Navy.\n'
          '• Class 11–12 PCB → NEET-UG (MBBS, BDS, BAMS), Nursing, or B.Pharm.\n'
          '• Polytechnic / Diploma (3 years) → Practical engineering or clean-tech labs right after Class 10.\n'
          '• Current top fit: ${topTrack.title} — finish Step ${state.roadmapDoneCount + 1} on Roadmap!';
    }
    return 'Great question, $name! Based on Class $cls and your ${state.totalXp} XP progress:\n'
        '• Focus track: ${topTrack.title} ($topPct% match).\n'
        '• Entrance & branches: ${topTrack.entranceInfo} • ${_branchSummary(topTrack)}.\n'
        '• Today\'s 10-minute step: Finish one 2-minute lesson in Learn and inspect your Roadmap branches.';
  }

  String _replyHi(
    String q,
    String name,
    int cls,
    CareerTrackCopy topTrack,
    int topPct,
    DishaAppState state,
  ) {
    if (_hasAny(q, ['तुलना', 'ai-ds', 'ece', 'इंजीनियरिंग', 'ml', 'engineering'])) {
      return '$name, प्रमुख करियर क्षेत्रों की सरल तुलना:\n'
          '• इंजीनियरिंग (PCM → JEE/CET/पॉलिटेक्निक): AI-DS व ML एआई मॉडल बनाते हैं; DS डेटा विश्लेषण; ECE चिप्स व 5G सेंसर; CSE सॉफ्टवेयर।\n'
          '• डॉक्टर (PCB → NEET-UG): MBBS/BDS रोगी इलाज के लिए, या B.Pharm/बायोटेक दवा अनुसंधान के लिए।\n'
          '• NDA (गणित + GAT + 5-दिन SSB): 12वीं के बाद थल सेना, वायु सेना व नौसेना ऑफिसर बनने का मार्ग।';
    }
    if (_hasAny(q, ['डॉक्टर', 'मेडिकल', 'neet', 'mbbs', 'फार्मा', 'doctor'])) {
      return 'कक्षा $cls के बाद मेडिकल व हेल्थ रास्ते, $name:\n'
          '• मुख्य विषय: 11वीं–12वीं PCB और NCERT जीवविज्ञान, रसायन व भौतिकी।\n'
          '• डिग्रियाँ: NEET-UG से MBBS/BDS/BAMS, या B.Sc नर्सिंग और B.Pharm।\n'
          '• अगला कदम: रोडमैप में "डॉक्टर और मेडिकल" चुनकर 2 मिनट की गतिविधि पूरी करें।';
    }
    if (_hasAny(q, ['nda', 'रक्षा', 'सेना', 'ssb', 'defence'])) {
      return 'कक्षा $cls के लिए NDA और रक्षा सेवा गाइड, $name:\n'
          '• लिखित परीक्षा: UPSC NDA (11वीं–12वीं गणित और GAT)।\n'
          '• विंग नियम: वायु सेना व नौसेना के लिए 12वीं भौतिकी + गणित ज़रूरी; थल सेना किसी भी स्ट्रीम से।\n'
          '• SSB: नियमित फिटनेस, स्पष्ट बोलना और ईमानदार टीमवर्क अभ्यास करें।';
    }
    if (_hasAny(q, ['माता', 'घर', 'talk'])) {
      return '$name, घर पर शांत चर्चा के लिए 3 आसान कदम:\n'
          '1. अपना प्रमुख मिलान दिखाएँ: ${topTrack.title} ($topPct% मिलान)।\n'
          '2. प्रवेश परीक्षा व अवधि बताएँ: ${topTrack.entranceInfo} (${topTrack.timeline})।\n'
          '3. मुख्य शाखाएँ (${_branchSummary(topTrack)}) दिखाकर साथ में एक 2-मिनट का पाठ देखें।';
    }
    if (_hasAny(q, ['मिलान', 'करियर', 'राह'])) {
      return 'आपका सबसे मजबूत करियर मिलान है: ${topTrack.title} ($topPct%)।\n'
          '• प्रवेश व समय: ${topTrack.entranceInfo} • ${topTrack.timeline}\n'
          '• प्रमुख शाखाएँ: ${_branchSummary(topTrack)}\n'
          '• अगला कदम: आपने 6 में से ${state.roadmapDoneCount} रोडमैप कदम पूरे किए हैं — नारंगी कदम पूरा करें।';
    }
    if (_hasAny(q, ['कौशल', 'मुफ्त', 'शुरू'])) {
      return 'कक्षा $cls में आज से शुरू करने लायक 3 मुफ्त कौशल:\n'
          '• रोज़ 15 मिनट NCERT या लॉजिक के प्रश्न शांत मन से हल करना।\n'
          '• एक कॉपी में छोटे प्रोजेक्ट विचार या विज्ञान नोट्स लिखना।\n'
          '• दिशा "सीखें" से AI-DS, NEET और NDA के 2-मिनट के पाठ पूरे करना (+10 XP)।';
    }
    return 'बहुत अच्छा प्रश्न, $name! कक्षा $cls और आपके ${state.totalXp} XP के आधार पर:\n'
        '• प्रमुख दिशा: ${topTrack.title} ($topPct% मिलान)।\n'
        '• प्रवेश व शाखाएँ: ${topTrack.entranceInfo} • ${_branchSummary(topTrack)}।\n'
        '• आज का छोटा कदम: "सीखें" से एक 2-मिनट का पाठ पूरा करें और रोडमैप शाखाएँ देखें।';
  }

  String _replyMr(
    String q,
    String name,
    int cls,
    CareerTrackCopy topTrack,
    int topPct,
    DishaAppState state,
  ) {
    if (_hasAny(q, ['तुलना', 'ai-ds', 'ece', 'अभियांत्रिकी', 'ml', 'engineering'])) {
      return '$name, प्रमुख करिअर मार्गांची सोपी तुलना:\n'
          '• अभियांत्रिकी (PCM → JEE/CET/पॉलिटेक्निक): AI-DS आणि ML एआय मॉडेल्स बनवतात; DS डेटा विश्लेषण; ECE चिप्स व 5G; CSE सॉफ्टवेअर.\n'
          '• डॉक्टर (PCB → NEET-UG): MBBS/BDS रुग्णसेवेसाठी, तर B.Pharm/बायोटेक औषध संशोधनासाठी.\n'
          '• NDA (गणित + GAT + 5-दिवस SSB): बारावीनंतर लष्कर, वायुसेना व नौदल अधिकारी होण्याचा मार्ग.';
    }
    if (_hasAny(q, ['डॉक्टर', 'वैद्यकीय', 'neet', 'mbbs', 'फार्मसी', 'doctor'])) {
      return 'इयत्ता $cls वी नंतर वैद्यकीय आणि फार्मसी पर्याय, $name:\n'
          '• मुख्य विषय: 11वी–12वी PCB आणि NCERT जीवशास्त्र, रसायनशास्त्र व भौतिकशास्त्र.\n'
          '• पदव्या: NEET-UG मधून MBBS/BDS/BAMS, किंवा B.Sc नर्सिंग आणि B.Pharm.\n'
          '• पुढचे पाऊल: मार्गामध्ये "डॉक्टर आणि वैद्यकीय" निवडून पहिली कृती पूर्ण करा.';
    }
    if (_hasAny(q, ['nda', 'संरक्षण', 'लष्कर', 'ssb', 'defence'])) {
      return 'इयत्ता $cls वी साठी NDA आणि संरक्षण दल मार्गदर्शन, $name:\n'
          '• लेखी परीक्षा: UPSC NDA (11वी–12वी गणित आणि GAT).\n'
          '• विंग नियम: वायुसेना व नौदलासाठी 12वी भौतिकशास्त्र + गणित आवश्यक; लष्करासाठी कोणतीही शाखा चालते.\n'
          '• SSB: नियमित फिटनेस, स्पष्ट संवाद आणि प्रामाणिक टीमवर्क सराव करा.';
    }
    if (_hasAny(q, ['पालक', 'घर', 'बोल'])) {
      return '$name, घरी शांतपणे बोलण्यासाठी 3 सोप्या पायऱ्या:\n'
          '1. तुमचा सर्वोत्तम पर्याय दाखवा: ${topTrack.title} ($topPct% जुळणूक).\n'
          '2. प्रवेश परीक्षा व कालावधी सांगा: ${topTrack.entranceInfo} (${topTrack.timeline}).\n'
          '3. मुख्य शाखा (${_branchSummary(topTrack)}) दाखवून सोबत एक 2-मिनिटांचा धडा पहा.';
    }
    if (_hasAny(q, ['पर्याय', 'करिअर', 'समजावून'])) {
      return 'तुमची सर्वात मजबूत करिअर जुळणूक: ${topTrack.title} ($topPct%).\n'
          '• प्रवेश व कालावधी: ${topTrack.entranceInfo} • ${topTrack.timeline}\n'
          '• प्रसिद्ध शाखा: ${_branchSummary(topTrack)}\n'
          '• पुढचे पाऊल: तुम्ही 6 पैकी ${state.roadmapDoneCount} पावले पूर्ण केली आहेत — केशरी पाऊल पूर्ण करा.';
    }
    if (_hasAny(q, ['कौशल्य', 'मोफत', 'सुरू'])) {
      return 'इयत्ता $cls वी मध्ये आजच सुरू करता येतील अशी 3 मोफत कौशल्ये:\n'
          '• दररोज 15 मिनिटे NCERT किंवा तार्किक प्रश्न शांतपणे सोडवणे.\n'
          '• वहीत छोट्या कल्पना किंवा विज्ञान टिपा नोंदवणे.\n'
          '• दिशा "शिका" मधून AI-DS, NEET व NDA चे 2-मिनिटांचे धडे पूर्ण करणे (+10 XP).';
    }
    return 'छान प्रश्न, $name! इयत्ता $cls वी आणि तुमच्या ${state.totalXp} XP नुसार:\n'
        '• मुख्य दिशा: ${topTrack.title} ($topPct% जुळणूक).\n'
        '• प्रवेश व शाखा: ${topTrack.entranceInfo} • ${_branchSummary(topTrack)}.\n'
        '• आजचे छोटे पाऊल: "शिका" मधून एक 2-मिनिटांचा धडा पूर्ण करा आणि रोडमॅप शाखा पहा.';
  }
}
