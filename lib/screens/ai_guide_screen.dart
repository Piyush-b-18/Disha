import 'package:flutter/material.dart';

import '../l10n/disha_strings.dart';
import '../services/disha_ai_service.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import '../widgets/disha_button.dart';
import '../widgets/disha_state_views.dart';

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.isUser,
    this.isLive = false,
    this.usedFallback = false,
  });

  final String text;
  final bool isUser;
  final bool isLive;
  final bool usedFallback;
}

/// Interactive Disha AI Guide screen supporting live Google Gemini replies
/// with automatic fallback to the built-in offline career mentor.
class AiGuideScreen extends StatefulWidget {
  const AiGuideScreen({
    super.key,
    required this.appState,
    this.initialPrompt,
    this.aiService = const DishaAiService(),
  });

  final DishaAppState appState;
  final String? initialPrompt;
  final DishaAiService aiService;

  @override
  State<AiGuideScreen> createState() => _AiGuideScreenState();
}

class _AiGuideScreenState extends State<AiGuideScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [];

  bool _isThinking = false;
  bool _showEmptyError = false;

  @override
  void initState() {
    super.initState();
    final strings = DishaStrings.of(widget.appState.language);
    _messages.add(
      _ChatMessage(
        text: strings.aiGreeting(widget.appState.userName),
        isUser: false,
        isLive: widget.appState.hasGeminiKey,
      ),
    );
    if (widget.initialPrompt != null &&
        widget.initialPrompt!.trim().isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _sendMessage(widget.initialPrompt!);
        }
      });
    }
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage(String rawText) async {
    final text = rawText.trim();
    if (text.isEmpty) {
      setState(() => _showEmptyError = true);
      return;
    }
    if (_isThinking) return;

    final strings = DishaStrings.of(widget.appState.language);
    final animate = DishaMotion.shouldAnimate(context);

    setState(() {
      _showEmptyError = false;
      _isThinking = true;
      _messages.add(_ChatMessage(text: text, isUser: true));
      _inputController.clear();
    });
    _scrollToBottom();

    widget.appState.recordAiQuestion(
      text.length > 36 ? '${text.substring(0, 36)}...' : text,
    );

    final reply = await widget.aiService.ask(
      prompt: text,
      appState: widget.appState,
      strings: strings,
      simulateThinking: animate,
    );

    if (!mounted) return;
    setState(() {
      _isThinking = false;
      _messages.add(
        _ChatMessage(
          text: reply.text,
          isUser: false,
          isLive: reply.isLive,
          usedFallback: reply.usedFallback,
        ),
      );
    });
    _scrollToBottom();
  }

  void _openKeySettingsSheet(DishaStrings strings) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: DishaColors.cardLight,
      shape: RoundedRectangleBorder(borderRadius: DishaRadius.bottomSheetBorder),
      builder: (_) => _GeminiKeySheet(
        initialKey: widget.appState.geminiApiKey,
        hasGeminiKey: widget.appState.hasGeminiKey,
        strings: strings,
        onSave: (value) {
          widget.appState.setGeminiApiKey(value);
          setState(() {});
        },
        onClear: () {
          widget.appState.setGeminiApiKey('');
          setState(() {});
        },
      ),
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      final target = _scrollController.position.maxScrollExtent;
      if (DishaMotion.shouldAnimate(context)) {
        _scrollController.animateTo(
          target,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
        );
      } else {
        _scrollController.jumpTo(target);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = DishaStrings.of(widget.appState.language);
    final matches = widget.appState.computeCareerMatches(strings);
    final topTrack = strings.careerTracks[matches.first.trackIndex];
    final topSafe = MediaQuery.paddingOf(context).top;
    final hasLiveKey = widget.appState.hasGeminiKey;

    return Scaffold(
      backgroundColor: DishaColors.lightBackground,
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(gradient: DishaColors.heroGradient),
            padding: EdgeInsets.fromLTRB(
              DishaSpacing.screenPadding,
              topSafe + DishaSpacing.sm,
              DishaSpacing.screenPadding,
              DishaSpacing.md,
            ),
            child: Row(
              children: [
                Semantics(
                  button: true,
                  label: 'Back',
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: DishaRadius.pillBorder,
                    child: Container(
                      width: DishaSpacing.minTouchTarget,
                      height: DishaSpacing.minTouchTarget,
                      decoration: BoxDecoration(
                        color: DishaColors.forest,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: DishaColors.borderDark,
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        color: DishaColors.textOnDark,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: DishaSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strings.aiTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: DishaTypography.h2.copyWith(
                          color: DishaColors.textOnDark,
                        ),
                      ),
                      Text(
                        '${strings.classPrefix(widget.appState.studentClass)} • ${topTrack.title}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: DishaTypography.label.copyWith(
                          color: DishaColors.mint,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: DishaSpacing.xs),
                Semantics(
                  button: true,
                  label: strings.aiConnectBtn,
                  child: InkWell(
                    onTap: () => _openKeySettingsSheet(strings),
                    borderRadius: DishaRadius.pillBorder,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minWidth: DishaSpacing.minTouchTarget,
                        minHeight: DishaSpacing.minTouchTarget,
                      ),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: DishaSpacing.sm,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: hasLiveKey
                                ? DishaColors.sunriseOrange
                                : DishaColors.forest,
                            borderRadius: DishaRadius.pillBorder,
                            border: Border.all(
                              color: DishaColors.borderDark,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                hasLiveKey
                                    ? Icons.auto_awesome_rounded
                                    : Icons.key_rounded,
                                size: 15,
                                color: hasLiveKey
                                    ? DishaColors.textOnLight
                                    : DishaColors.mint,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                hasLiveKey
                                    ? strings.aiLiveBadge
                                    : strings.aiConnectBtn,
                                style: DishaTypography.label.copyWith(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: hasLiveKey
                                      ? DishaColors.textOnLight
                                      : DishaColors.textOnDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: const EdgeInsets.fromLTRB(
                DishaSpacing.screenPadding,
                DishaSpacing.md,
                DishaSpacing.screenPadding,
                DishaSpacing.md,
              ),
              children: [
                Wrap(
                  spacing: DishaSpacing.xs,
                  runSpacing: DishaSpacing.xs,
                  children: strings.aiQuickPrompts.map((prompt) {
                    return Semantics(
                      button: true,
                      label: prompt,
                      child: InkWell(
                        onTap: () => _sendMessage(prompt),
                        borderRadius: DishaRadius.pillBorder,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: DishaSpacing.minTouchTarget,
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: DishaSpacing.sm,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: DishaColors.mint,
                              borderRadius: DishaRadius.pillBorder,
                              border: Border.all(
                                color: DishaColors.growthGreen,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.bolt_rounded,
                                  size: 16,
                                  color: DishaColors.deepForest,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    prompt,
                                    maxLines: 2,
                                    softWrap: true,
                                    style: DishaTypography.label.copyWith(
                                      color: DishaColors.textOnLight,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: DishaSpacing.md),
                for (final msg in _messages) ...[
                  Align(
                    alignment: msg.isUser
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.sizeOf(context).width * 0.84,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(DishaSpacing.md),
                        decoration: msg.isUser
                            ? BoxDecoration(
                                color: DishaColors.softPeach,
                                borderRadius: DishaRadius.cardBorder,
                              )
                            : DishaSurfaces.lightCard(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (!msg.isUser) ...[
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    msg.isLive
                                        ? Icons.auto_awesome_rounded
                                        : Icons.explore_rounded,
                                    size: 15,
                                    color: DishaColors.growthGreen,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    msg.isLive
                                        ? strings.aiLiveBadge
                                        : strings.aiOfflineBadge,
                                    style: DishaTypography.label.copyWith(
                                      fontSize: 12.5,
                                      color: DishaColors.growthGreen,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                            ],
                            Text(
                              msg.text,
                              style: DishaTypography.body.copyWith(
                                fontSize: 16,
                                color: DishaColors.textOnLight,
                              ),
                            ),
                            if (msg.usedFallback) ...[
                              const SizedBox(height: DishaSpacing.xs),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.info_outline_rounded,
                                    size: 14,
                                    color: DishaColors.mutedOnLight,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      strings.aiFallbackNotice,
                                      style: DishaTypography.label.copyWith(
                                        fontSize: 12,
                                        color: DishaColors.mutedOnLight,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: DishaSpacing.sm),
                ],
                if (_isThinking) ...[
                  DishaLoadingCard(label: strings.aiThinking),
                  const SizedBox(height: DishaSpacing.sm),
                ],
              ],
            ),
          ),
          if (_showEmptyError)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                DishaSpacing.screenPadding,
                0,
                DishaSpacing.screenPadding,
                DishaSpacing.xs,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: DishaSpacing.sm,
                  vertical: DishaSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: DishaColors.errorSurface,
                  borderRadius: DishaRadius.buttonBorder,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.error_outline_rounded,
                      size: 18,
                      color: DishaColors.error,
                    ),
                    const SizedBox(width: DishaSpacing.xs),
                    Expanded(
                      child: Text(
                        strings.aiEmptyError,
                        style: DishaTypography.label.copyWith(
                          color: DishaColors.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Container(
            decoration: const BoxDecoration(
              color: DishaColors.cardLight,
              border: Border(
                top: BorderSide(color: DishaColors.borderLight, width: 1),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  DishaSpacing.screenPadding,
                  DishaSpacing.xs,
                  DishaSpacing.screenPadding,
                  DishaSpacing.xs,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _inputController,
                        textInputAction: TextInputAction.send,
                        onSubmitted: _sendMessage,
                        onChanged: (_) {
                          if (_showEmptyError) {
                            setState(() => _showEmptyError = false);
                          }
                        },
                        style: DishaTypography.body.copyWith(
                          fontSize: 16,
                          color: DishaColors.textOnLight,
                        ),
                        decoration: InputDecoration(
                          hintText: strings.aiInputHint,
                          hintStyle: DishaTypography.body.copyWith(
                            fontSize: 16,
                            color: DishaColors.mutedOnLight,
                          ),
                          filled: true,
                          fillColor: DishaColors.lightBackground,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: DishaSpacing.md,
                            vertical: DishaSpacing.sm,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: DishaRadius.buttonBorder,
                            borderSide: const BorderSide(
                              color: DishaColors.borderLight,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: DishaRadius.buttonBorder,
                            borderSide: const BorderSide(
                              color: DishaColors.borderLight,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: DishaRadius.buttonBorder,
                            borderSide: const BorderSide(
                              color: DishaColors.growthGreen,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: DishaSpacing.xs),
                    Semantics(
                      button: true,
                      label: 'Send question',
                      child: InkWell(
                        onTap: () => _sendMessage(_inputController.text),
                        borderRadius: DishaRadius.buttonBorder,
                        child: Container(
                          width: DishaSpacing.minTouchTarget,
                          height: DishaSpacing.minTouchTarget,
                          decoration: BoxDecoration(
                            color: DishaColors.growthGreen,
                            borderRadius: DishaRadius.buttonBorder,
                          ),
                          child: const Icon(
                            Icons.send_rounded,
                            color: DishaColors.textOnDark,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GeminiKeySheet extends StatefulWidget {
  const _GeminiKeySheet({
    required this.initialKey,
    required this.hasGeminiKey,
    required this.strings,
    required this.onSave,
    required this.onClear,
  });

  final String initialKey;
  final bool hasGeminiKey;
  final DishaStrings strings;
  final ValueChanged<String> onSave;
  final VoidCallback onClear;

  @override
  State<_GeminiKeySheet> createState() => _GeminiKeySheetState();
}

class _GeminiKeySheetState extends State<_GeminiKeySheet> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialKey);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * 0.85;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            DishaSpacing.screenPadding,
            DishaSpacing.md,
            DishaSpacing.screenPadding,
            DishaSpacing.lg + bottomInset,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: DishaColors.borderLight,
                    borderRadius: DishaRadius.pillBorder,
                  ),
                ),
              ),
              const SizedBox(height: DishaSpacing.md),
              Text(
                widget.strings.aiKeySheetTitle,
                style: DishaTypography.h1.copyWith(
                  color: DishaColors.textOnLight,
                ),
              ),
              const SizedBox(height: DishaSpacing.xs),
              Text(
                widget.strings.aiKeySheetSubtitle,
                style: DishaTypography.body.copyWith(
                  fontSize: 16,
                  color: DishaColors.mutedOnLight,
                ),
              ),
              const SizedBox(height: DishaSpacing.md),
              Text(
                widget.strings.aiKeyInputLabel,
                style: DishaTypography.label.copyWith(
                  color: DishaColors.textOnLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: DishaSpacing.xs),
              TextField(
                controller: _controller,
                obscureText: true,
                style: DishaTypography.body.copyWith(
                  fontSize: 16,
                  color: DishaColors.textOnLight,
                ),
                decoration: InputDecoration(
                  hintText: 'AIza...',
                  hintStyle: DishaTypography.body.copyWith(
                    fontSize: 16,
                    color: DishaColors.mutedOnLight,
                  ),
                  prefixIcon: const Icon(
                    Icons.key_rounded,
                    color: DishaColors.growthGreen,
                  ),
                  filled: true,
                  fillColor: DishaColors.lightBackground,
                  border: OutlineInputBorder(
                    borderRadius: DishaRadius.buttonBorder,
                    borderSide: const BorderSide(
                      color: DishaColors.borderLight,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: DishaRadius.buttonBorder,
                    borderSide: const BorderSide(
                      color: DishaColors.borderLight,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: DishaRadius.buttonBorder,
                    borderSide: const BorderSide(
                      color: DishaColors.growthGreen,
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: DishaSpacing.md),
              DishaButton(
                label: widget.strings.aiKeySaveBtn,
                leadingIcon: Icons.auto_awesome_rounded,
                onPressed: () {
                  final val = _controller.text;
                  Navigator.of(context).pop();
                  widget.onSave(val);
                },
              ),
              if (widget.hasGeminiKey) ...[
                const SizedBox(height: DishaSpacing.sm),
                DishaButton(
                  label: widget.strings.aiKeyClearBtn,
                  variant: DishaButtonVariant.reward,
                  onPressed: () {
                    Navigator.of(context).pop();
                    widget.onClear();
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
