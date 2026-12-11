import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/disha_strings.dart';
import '../state/disha_app_state.dart';
import '../theme/disha_theme.dart';
import '../widgets/disha_button.dart';
import '../widgets/disha_compass_graphic.dart';
import '../widgets/disha_option_card.dart';
import '../widgets/disha_progress_bar.dart';

/// Clean 3-step Sunrise Path login & quick setup screen:
/// Step 1: Student name & optional contact
/// Step 2: 4-digit PIN (create or verify saved profile)
/// Step 3: Language & class selection
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.appState,
  });

  final DishaAppState appState;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _contactController;
  final TextEditingController _pinController = TextEditingController();

  int _step = 0;
  late DishaLanguage _selectedLanguage;
  late int _selectedClass;
  bool _showNameError = false;
  String? _pinError;
  bool _obscurePin = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.appState.hasPin ? widget.appState.userName : '',
    );
    _contactController = TextEditingController(
      text: widget.appState.hasPin ? widget.appState.userContact : '',
    );
    _selectedLanguage = widget.appState.language;
    _selectedClass = widget.appState.studentClass;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _cycleLanguage() {
    const values = DishaLanguage.values;
    final next = values[(values.indexOf(_selectedLanguage) + 1) % values.length];
    setState(() => _selectedLanguage = next);
  }

  void _handleStep1Next() {
    if (_nameController.text.trim().isEmpty) {
      setState(() => _showNameError = true);
      return;
    }
    setState(() {
      _showNameError = false;
      _pinError = null;
      _step = 1;
    });
  }

  void _handleStep2Next(DishaStrings strings) {
    final pin = _pinController.text.trim();
    if (!RegExp(r'^\d{4}$').hasMatch(pin)) {
      setState(() => _pinError = strings.loginPinFormatError);
      return;
    }

    if (widget.appState.isReturningProfile(_nameController.text) &&
        !widget.appState.verifyPin(pin)) {
      setState(() => _pinError = strings.loginPinMismatchError);
      return;
    }

    setState(() {
      _pinError = null;
      _step = 2;
    });
  }

  void _handleFinishLogin() {
    widget.appState.completeLogin(
      name: _nameController.text,
      contact: _contactController.text,
      pin: _pinController.text,
      language: _selectedLanguage,
      studentClass: _selectedClass,
    );
  }

  void _handleResetProfile() {
    widget.appState.resetSavedProfile();
    setState(() {
      _nameController.clear();
      _contactController.clear();
      _pinController.clear();
      _pinError = null;
      _step = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = DishaStrings.of(_selectedLanguage);
    final animate = DishaMotion.shouldAnimate(context);
    final topSafe = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: DishaColors.lightBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(gradient: DishaColors.heroGradient),
              padding: EdgeInsets.fromLTRB(
                DishaSpacing.screenPadding,
                topSafe + DishaSpacing.md,
                DishaSpacing.screenPadding,
                DishaSpacing.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (_step > 0) ...[
                        Semantics(
                          button: true,
                          label: 'Back',
                          child: InkWell(
                            onTap: () => setState(() => _step -= 1),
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
                      ],
                      Expanded(
                        child: Text(
                          strings.loginStepTemplate(_step + 1, 3),
                          style: DishaTypography.label.copyWith(
                            color: DishaColors.mint,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Semantics(
                        button: true,
                        label:
                            'Switch language (${_selectedLanguage.nativeName})',
                        child: InkWell(
                          onTap: _cycleLanguage,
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
                                  color: DishaColors.forest,
                                  borderRadius: DishaRadius.pillBorder,
                                  border: Border.all(
                                    color: DishaColors.borderDark,
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.translate_rounded,
                                      size: 16,
                                      color: DishaColors.mint,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      _selectedLanguage.nativeName,
                                      style: DishaTypography.label.copyWith(
                                        color: DishaColors.textOnDark,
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
                  const SizedBox(height: DishaSpacing.sm),
                  DishaProgressBar(
                    progress: (_step + 1) / 3,
                    trackColor: DishaColors.forest,
                    semanticsLabel: strings.loginStepTemplate(_step + 1, 3),
                  ),
                  const SizedBox(height: DishaSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShaderMask(
                              blendMode: BlendMode.srcIn,
                              shaderCallback: (bounds) => DishaColors
                                  .highlightGradient
                                  .createShader(bounds),
                              child: Text(
                                strings.loginWelcomeTitle,
                                style: DishaTypography.h1.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: DishaSpacing.xxs),
                            Text(
                              strings.loginSubtitle,
                              style: DishaTypography.body.copyWith(
                                color: DishaColors.mutedOnDark,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: DishaSpacing.sm),
                      const DishaCompassGraphic(size: 76),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              transform: Matrix4.translationValues(0, -18, 0),
              decoration: const BoxDecoration(
                color: DishaColors.lightBackground,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(DishaRadius.bottomSheet),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(
                DishaSpacing.screenPadding,
                DishaSpacing.lg,
                DishaSpacing.screenPadding,
                DishaSpacing.xl,
              ),
              child: AnimatedSwitcher(
                duration:
                    animate ? DishaMotion.screenTransition : Duration.zero,
                child: _step == 0
                    ? _buildStepOne(strings)
                    : (_step == 1
                        ? _buildStepTwoPin(strings)
                        : _buildStepThree(strings)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepOne(DishaStrings strings) {
    return Container(
      key: const ValueKey<int>(0),
      padding: const EdgeInsets.all(DishaSpacing.md),
      decoration: DishaSurfaces.lightCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.loginNameLabel,
            style: DishaTypography.label.copyWith(
              color: DishaColors.textOnLight,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: DishaSpacing.xs),
          TextField(
            controller: _nameController,
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              if (_showNameError) {
                setState(() => _showNameError = false);
              }
            },
            style: DishaTypography.body.copyWith(
              color: DishaColors.textOnLight,
            ),
            decoration: InputDecoration(
              hintText: strings.loginNameHint,
              hintStyle: DishaTypography.body.copyWith(
                color: DishaColors.mutedOnLight,
              ),
              prefixIcon: const Icon(
                Icons.person_outline_rounded,
                color: DishaColors.growthGreen,
              ),
              filled: true,
              fillColor: DishaColors.lightBackground,
              border: OutlineInputBorder(
                borderRadius: DishaRadius.buttonBorder,
                borderSide: const BorderSide(color: DishaColors.borderLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: DishaRadius.buttonBorder,
                borderSide: BorderSide(
                  color: _showNameError
                      ? DishaColors.error
                      : DishaColors.borderLight,
                  width: _showNameError ? 2 : 1,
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
          if (_showNameError) ...[
            const SizedBox(height: DishaSpacing.xs),
            _ErrorBanner(message: strings.loginNameError),
          ],
          const SizedBox(height: DishaSpacing.md),
          Text(
            strings.loginContactLabel,
            style: DishaTypography.label.copyWith(
              color: DishaColors.textOnLight,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: DishaSpacing.xs),
          TextField(
            controller: _contactController,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _handleStep1Next(),
            style: DishaTypography.body.copyWith(
              color: DishaColors.textOnLight,
            ),
            decoration: InputDecoration(
              hintText: strings.loginContactHint,
              hintStyle: DishaTypography.body.copyWith(
                color: DishaColors.mutedOnLight,
              ),
              prefixIcon: const Icon(
                Icons.alternate_email_rounded,
                color: DishaColors.mutedOnLight,
              ),
              filled: true,
              fillColor: DishaColors.lightBackground,
              border: OutlineInputBorder(
                borderRadius: DishaRadius.buttonBorder,
                borderSide: const BorderSide(color: DishaColors.borderLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: DishaRadius.buttonBorder,
                borderSide: const BorderSide(color: DishaColors.borderLight),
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
          const SizedBox(height: DishaSpacing.lg),
          DishaButton(
            label: strings.loginContinueBtn,
            trailingIcon: Icons.arrow_forward_rounded,
            onPressed: _handleStep1Next,
          ),
        ],
      ),
    );
  }

  Widget _buildStepTwoPin(DishaStrings strings) {
    final returning = widget.appState.isReturningProfile(_nameController.text);

    return Container(
      key: const ValueKey<int>(1),
      padding: const EdgeInsets.all(DishaSpacing.md),
      decoration: DishaSurfaces.lightCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            returning ? strings.loginPinVerifyTitle : strings.loginPinCreateTitle,
            style: DishaTypography.h2.copyWith(color: DishaColors.textOnLight),
          ),
          const SizedBox(height: DishaSpacing.md),
          Text(
            strings.loginPinLabel,
            style: DishaTypography.label.copyWith(
              color: DishaColors.textOnLight,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: DishaSpacing.xs),
          TextField(
            controller: _pinController,
            keyboardType: TextInputType.number,
            obscureText: _obscurePin,
            maxLength: 4,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _handleStep2Next(strings),
            onChanged: (_) {
              if (_pinError != null) {
                setState(() => _pinError = null);
              }
            },
            style: DishaTypography.h2.copyWith(
              color: DishaColors.textOnLight,
            ),
            decoration: InputDecoration(
              counterText: '',
              hintText: strings.loginPinHint,
              hintStyle: DishaTypography.body.copyWith(
                color: DishaColors.mutedOnLight,
              ),
              prefixIcon: const Icon(
                Icons.lock_outline_rounded,
                color: DishaColors.growthGreen,
              ),
              suffixIcon: IconButton(
                onPressed: () => setState(() => _obscurePin = !_obscurePin),
                icon: Icon(
                  _obscurePin
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: DishaColors.mutedOnLight,
                ),
              ),
              filled: true,
              fillColor: DishaColors.lightBackground,
              border: OutlineInputBorder(
                borderRadius: DishaRadius.buttonBorder,
                borderSide: const BorderSide(color: DishaColors.borderLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: DishaRadius.buttonBorder,
                borderSide: BorderSide(
                  color: _pinError != null
                      ? DishaColors.error
                      : DishaColors.borderLight,
                  width: _pinError != null ? 2 : 1,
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
          if (_pinError != null) ...[
            const SizedBox(height: DishaSpacing.xs),
            _ErrorBanner(message: _pinError!),
          ],
          if (returning) ...[
            const SizedBox(height: DishaSpacing.sm),
            TextButton(
              onPressed: _handleResetProfile,
              child: Text(
                strings.loginResetPinLink,
                style: DishaTypography.label.copyWith(
                  color: DishaColors.growthGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          const SizedBox(height: DishaSpacing.md),
          DishaButton(
            label: strings.loginContinueBtn,
            trailingIcon: Icons.arrow_forward_rounded,
            onPressed: () => _handleStep2Next(strings),
          ),
        ],
      ),
    );
  }

  Widget _buildStepThree(DishaStrings strings) {
    return Column(
      key: const ValueKey<int>(2),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.loginSetupTitle,
          style: DishaTypography.h2.copyWith(color: DishaColors.textOnLight),
        ),
        const SizedBox(height: DishaSpacing.md),
        Text(
          strings.profileLanguageTitle,
          style: DishaTypography.label.copyWith(
            color: DishaColors.mutedOnLight,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: DishaSpacing.xs),
        for (final lang in DishaLanguage.values) ...[
          DishaOptionCard(
            compact: true,
            leadingIcon: Icons.translate_rounded,
            label: lang.nativeName,
            isSelected: _selectedLanguage == lang,
            onTap: () => setState(() => _selectedLanguage = lang),
          ),
          const SizedBox(height: DishaSpacing.xs),
        ],
        const SizedBox(height: DishaSpacing.md),
        Text(
          strings.profileClassTitle,
          style: DishaTypography.label.copyWith(
            color: DishaColors.mutedOnLight,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: DishaSpacing.xs),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: DishaOptionCard(
                  compact: true,
                  label: strings.classPrefix(9),
                  isSelected: _selectedClass == 9,
                  onTap: () => setState(() => _selectedClass = 9),
                ),
              ),
              const SizedBox(width: DishaSpacing.sm),
              Expanded(
                child: DishaOptionCard(
                  compact: true,
                  label: strings.classPrefix(10),
                  isSelected: _selectedClass == 10,
                  onTap: () => setState(() => _selectedClass = 10),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: DishaSpacing.sm),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: DishaOptionCard(
                  compact: true,
                  label: strings.classPrefix(11),
                  isSelected: _selectedClass == 11,
                  onTap: () => setState(() => _selectedClass = 11),
                ),
              ),
              const SizedBox(width: DishaSpacing.sm),
              Expanded(
                child: DishaOptionCard(
                  compact: true,
                  label: strings.classPrefix(12),
                  isSelected: _selectedClass == 12,
                  onTap: () => setState(() => _selectedClass = 12),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: DishaSpacing.lg),
        DishaButton(
          label: strings.loginStartBtn,
          variant: DishaButtonVariant.reward,
          trailingIcon: Icons.wb_sunny_rounded,
          onPressed: _handleFinishLogin,
        ),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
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
              message,
              style: DishaTypography.label.copyWith(
                color: DishaColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
