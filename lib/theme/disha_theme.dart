import 'package:flutter/material.dart';

/// Color tokens for Disha — "Sunrise Path" design system.
///
/// Contrast rules:
/// - White text ([textOnDark]) on greens ([deepForest], [forest], [growthGreen]).
/// - Dark text ([textOnLight]) on orange ([sunriseOrange]), peach ([softPeach]),
///   mint ([mint]), and white ([cardLight]).
abstract final class DishaColors {
  static const Color deepForest = Color(0xFF06302A);
  static const Color forest = Color(0xFF0B4A3F);
  static const Color growthGreen = Color(0xFF178A5B);
  static const Color growthGreenEdge = Color(0xFF0F6B46);

  static const Color sunriseOrange = Color(0xFFFF9A2E);
  static const Color sunriseOrangeEdge = Color(0xFFD97714);
  static const Color softPeach = Color(0xFFFFE3C2);
  static const Color mint = Color(0xFFD9F7EA);

  static const Color lightBackground = Color(0xFFF7FAF7);
  static const Color cardLight = Color(0xFFFFFFFF);

  static const Color textOnLight = Color(0xFF10231F);
  static const Color mutedOnLight = Color(0xFF52645E);

  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color mutedOnDark = Color(0xFFC4D8D1);

  static const Color borderLight = Color(0xFFDCE5E0);
  static const Color borderDark = Color(0x14FFFFFF); // 1px white at 8%

  static const Color success = Color(0xFF178A5B);
  static const Color error = Color(0xFFC62828);
  static const Color errorSurface = Color(0xFFFDECEC);
  static const Color locked = Color(0xFFAAB5B1);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [deepForest, forest],
  );

  static const LinearGradient highlightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [mint, softPeach],
  );
}

/// Spacing and sizing constants (4, 8, 12, 16, 24, 32, 48).
abstract final class DishaSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double screenPadding = 20;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  static const double minTouchTarget = 48;
  static const double mainButtonHeight = 56;
  static const double buttonBottomEdge = 4;
  static const double progressBarHeight = 12;
}

/// Corner radius tokens.
abstract final class DishaRadius {
  static const double card = 18;
  static const double button = 14;
  static const double bottomSheet = 28;
  static const double pill = 999;

  static BorderRadius get cardBorder => BorderRadius.circular(card);
  static BorderRadius get buttonBorder => BorderRadius.circular(button);
  static BorderRadius get bottomSheetBorder =>
      const BorderRadius.vertical(top: Radius.circular(bottomSheet));
  static BorderRadius get pillBorder => BorderRadius.circular(pill);
}

/// Surface decorations and shadows separating dark vs. light zones.
abstract final class DishaSurfaces {
  /// Light area shadow: #06302A at 8%, blur 16, y 6.
  static const List<BoxShadow> lightShadow = [
    BoxShadow(
      color: Color(0x1406302A),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];

  /// Elevated floating surface shadow: #06302A at 14%, blur 24, y 8.
  static const List<BoxShadow> floatingShadow = [
    BoxShadow(
      color: Color(0x2406302A),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  /// Dark card: no shadows; separated by shade and 1px white 8% border.
  static BoxDecoration darkCard({
    Color color = DishaColors.forest,
    double radius = DishaRadius.card,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: DishaColors.borderDark, width: 1),
    );
  }

  /// Light card: white surface with subtle #06302A shadow.
  static BoxDecoration lightCard({
    Color color = DishaColors.cardLight,
    double radius = DishaRadius.card,
    Color? borderColor,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: borderColor != null
          ? Border.all(color: borderColor, width: 1)
          : null,
      boxShadow: lightShadow,
    );
  }
}

/// Motion curves, durations, and reduced-motion helper.
abstract final class DishaMotion {
  static const Duration screenTransition = Duration(milliseconds: 250);
  static const Duration cardStagger = Duration(milliseconds: 80);
  static const Duration sectionReveal = Duration(milliseconds: 420);
  static const Duration tapScale = Duration(milliseconds: 90);
  static const Duration countUp = Duration(milliseconds: 950);
  static const Duration storyAutoSlide = Duration(seconds: 5);
  static const Duration xpFloat = Duration(milliseconds: 1100);
  static const Duration confetti = Duration(milliseconds: 1350);

  static const double pressedScale = 0.97;
  static const double scrollRisePx = 24;

  /// Respects the phone's "remove animations" accessibility setting.
  static bool shouldAnimate(BuildContext context) {
    return !MediaQuery.disableAnimationsOf(context);
  }
}

/// Bundled typography scale (Baloo 2 for headings, Mukta for body).
///
/// Uses zero tight letter spacing and avoids forced capitals so English,
/// Hindi, and Marathi scripts stay legible in sunlight.
abstract final class DishaTypography {
  static const String headingFamily = 'Baloo2';
  static const String bodyFamily = 'Mukta';

  static const TextStyle display = TextStyle(
    fontFamily: headingFamily,
    fontSize: 40,
    fontWeight: FontWeight.w600,
    fontVariations: [FontVariation('wght', 600)],
    height: 1.2,
  );

  static const TextStyle h1 = TextStyle(
    fontFamily: headingFamily,
    fontSize: 28,
    fontWeight: FontWeight.w600,
    fontVariations: [FontVariation('wght', 600)],
    height: 1.2,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: headingFamily,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    fontVariations: [FontVariation('wght', 600)],
    height: 1.2,
  );

  static const TextStyle bigNumber = TextStyle(
    fontFamily: headingFamily,
    fontSize: 44,
    fontWeight: FontWeight.w700,
    fontVariations: [FontVariation('wght', 700)],
    height: 1.2,
  );

  static const TextStyle body = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  static const TextStyle button = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
  );

  static const TextStyle label = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  static TextTheme textTheme({Color defaultColor = DishaColors.textOnLight}) {
    return TextTheme(
      displayLarge: display.copyWith(color: defaultColor),
      headlineLarge: h1.copyWith(color: defaultColor),
      headlineMedium: h2.copyWith(color: defaultColor),
      bodyLarge: body.copyWith(color: defaultColor),
      bodyMedium: body.copyWith(fontSize: 16, color: defaultColor),
      labelLarge: button.copyWith(color: defaultColor),
      labelMedium: label.copyWith(color: defaultColor),
      labelSmall: label.copyWith(color: defaultColor),
    );
  }
}

/// Top-level [ThemeData] builder for Disha.
abstract final class DishaTheme {
  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: DishaColors.growthGreen,
      onPrimary: DishaColors.textOnDark,
      primaryContainer: DishaColors.mint,
      onPrimaryContainer: DishaColors.textOnLight,
      secondary: DishaColors.sunriseOrange,
      onSecondary: DishaColors.textOnLight,
      secondaryContainer: DishaColors.softPeach,
      onSecondaryContainer: DishaColors.textOnLight,
      error: DishaColors.error,
      onError: DishaColors.textOnDark,
      surface: DishaColors.cardLight,
      onSurface: DishaColors.textOnLight,
      outline: DishaColors.borderLight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: DishaColors.lightBackground,
      fontFamily: DishaTypography.bodyFamily,
      textTheme: DishaTypography.textTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: DishaColors.deepForest,
        foregroundColor: DishaColors.textOnDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: DishaColors.cardLight,
        shape: RoundedRectangleBorder(
          borderRadius: DishaRadius.bottomSheetBorder,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: DishaColors.borderLight,
        thickness: 1,
      ),
    );
  }
}
