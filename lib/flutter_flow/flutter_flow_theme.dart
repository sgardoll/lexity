// ignore_for_file: overridden_fields, annotate_overrides

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class FlutterFlowTheme {
  static FlutterFlowTheme of(BuildContext context) {
    return LightModeTheme();
  }

  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary;
  late Color secondary;
  late Color tertiary;
  late Color alternate;
  late Color primaryText;
  late Color secondaryText;
  late Color primaryBackground;
  late Color secondaryBackground;
  late Color accent1;
  late Color accent2;
  late Color accent3;
  late Color accent4;
  late Color success;
  late Color warning;
  late Color error;
  late Color info;

  late Color customColor1;
  late Color customColor2;
  late Color customColor3;
  late Color customColor4;
  late Color customColor5;
  late Color customColor6;
  late Color customColor7;
  late Color imageryNight;
  late Color imagerySurface;
  late Color imageryTile;
  late Color imageryLine;
  late Color imageryMint;
  late Color imageryCream;
  late Color imageryMuted;
  late Color imageryOverlay;
  late Color imageryClear;
  late Color onboardingObsidian;
  late Color onboardingVignetteTop;
  late Color onboardingVignetteMid;
  late Color onboardingVignetteBottom;
  late Color onboardingGlass;
  late Color onboardingGlassDark;
  late Color onboardingGlassBorder;
  late Color onboardingAmber;
  late Color onboardingAmberGlow;
  late Color onboardingMintGlow;
  late Color onboardingMintSoft;
  late Color onboardingCardParchment;
  late Color onboardingCardChip;
  late Color onboardingInk;
  late Color onboardingInkMuted;
  late Color onboardingShadow;

  FFDesignTokens get designToken => FFDesignTokens(this);

  @Deprecated('Use displaySmallFamily instead')
  String get title1Family => displaySmallFamily;
  @Deprecated('Use displaySmall instead')
  TextStyle get title1 => typography.displaySmall;
  @Deprecated('Use headlineMediumFamily instead')
  String get title2Family => typography.headlineMediumFamily;
  @Deprecated('Use headlineMedium instead')
  TextStyle get title2 => typography.headlineMedium;
  @Deprecated('Use headlineSmallFamily instead')
  String get title3Family => typography.headlineSmallFamily;
  @Deprecated('Use headlineSmall instead')
  TextStyle get title3 => typography.headlineSmall;
  @Deprecated('Use titleMediumFamily instead')
  String get subtitle1Family => typography.titleMediumFamily;
  @Deprecated('Use titleMedium instead')
  TextStyle get subtitle1 => typography.titleMedium;
  @Deprecated('Use titleSmallFamily instead')
  String get subtitle2Family => typography.titleSmallFamily;
  @Deprecated('Use titleSmall instead')
  TextStyle get subtitle2 => typography.titleSmall;
  @Deprecated('Use bodyMediumFamily instead')
  String get bodyText1Family => typography.bodyMediumFamily;
  @Deprecated('Use bodyMedium instead')
  TextStyle get bodyText1 => typography.bodyMedium;
  @Deprecated('Use bodySmallFamily instead')
  String get bodyText2Family => typography.bodySmallFamily;
  @Deprecated('Use bodySmall instead')
  TextStyle get bodyText2 => typography.bodySmall;

  String get displayLargeFamily => typography.displayLargeFamily;
  bool get displayLargeIsCustom => typography.displayLargeIsCustom;
  TextStyle get displayLarge => typography.displayLarge;
  String get displayMediumFamily => typography.displayMediumFamily;
  bool get displayMediumIsCustom => typography.displayMediumIsCustom;
  TextStyle get displayMedium => typography.displayMedium;
  String get displaySmallFamily => typography.displaySmallFamily;
  bool get displaySmallIsCustom => typography.displaySmallIsCustom;
  TextStyle get displaySmall => typography.displaySmall;
  String get headlineLargeFamily => typography.headlineLargeFamily;
  bool get headlineLargeIsCustom => typography.headlineLargeIsCustom;
  TextStyle get headlineLarge => typography.headlineLarge;
  String get headlineMediumFamily => typography.headlineMediumFamily;
  bool get headlineMediumIsCustom => typography.headlineMediumIsCustom;
  TextStyle get headlineMedium => typography.headlineMedium;
  String get headlineSmallFamily => typography.headlineSmallFamily;
  bool get headlineSmallIsCustom => typography.headlineSmallIsCustom;
  TextStyle get headlineSmall => typography.headlineSmall;
  String get titleLargeFamily => typography.titleLargeFamily;
  bool get titleLargeIsCustom => typography.titleLargeIsCustom;
  TextStyle get titleLarge => typography.titleLarge;
  String get titleMediumFamily => typography.titleMediumFamily;
  bool get titleMediumIsCustom => typography.titleMediumIsCustom;
  TextStyle get titleMedium => typography.titleMedium;
  String get titleSmallFamily => typography.titleSmallFamily;
  bool get titleSmallIsCustom => typography.titleSmallIsCustom;
  TextStyle get titleSmall => typography.titleSmall;
  String get labelLargeFamily => typography.labelLargeFamily;
  bool get labelLargeIsCustom => typography.labelLargeIsCustom;
  TextStyle get labelLarge => typography.labelLarge;
  String get labelMediumFamily => typography.labelMediumFamily;
  bool get labelMediumIsCustom => typography.labelMediumIsCustom;
  TextStyle get labelMedium => typography.labelMedium;
  String get labelSmallFamily => typography.labelSmallFamily;
  bool get labelSmallIsCustom => typography.labelSmallIsCustom;
  TextStyle get labelSmall => typography.labelSmall;
  String get bodyLargeFamily => typography.bodyLargeFamily;
  bool get bodyLargeIsCustom => typography.bodyLargeIsCustom;
  TextStyle get bodyLarge => typography.bodyLarge;
  String get bodyMediumFamily => typography.bodyMediumFamily;
  bool get bodyMediumIsCustom => typography.bodyMediumIsCustom;
  TextStyle get bodyMedium => typography.bodyMedium;
  String get bodySmallFamily => typography.bodySmallFamily;
  bool get bodySmallIsCustom => typography.bodySmallIsCustom;
  TextStyle get bodySmall => typography.bodySmall;
  String get onboardingWordHeroFamily => typography.onboardingWordHeroFamily;
  bool get onboardingWordHeroIsCustom => typography.onboardingWordHeroIsCustom;
  TextStyle get onboardingWordHero => typography.onboardingWordHero;
  String get onboardingWordMiniFamily => typography.onboardingWordMiniFamily;
  bool get onboardingWordMiniIsCustom => typography.onboardingWordMiniIsCustom;
  TextStyle get onboardingWordMini => typography.onboardingWordMini;
  String get onboardingEyebrowFamily => typography.onboardingEyebrowFamily;
  bool get onboardingEyebrowIsCustom => typography.onboardingEyebrowIsCustom;
  TextStyle get onboardingEyebrow => typography.onboardingEyebrow;
  String get onboardingQuoteFamily => typography.onboardingQuoteFamily;
  bool get onboardingQuoteIsCustom => typography.onboardingQuoteIsCustom;
  TextStyle get onboardingQuote => typography.onboardingQuote;
  String get onboardingMicroFamily => typography.onboardingMicroFamily;
  bool get onboardingMicroIsCustom => typography.onboardingMicroIsCustom;
  TextStyle get onboardingMicro => typography.onboardingMicro;

  Typography get typography => ThemeTypography(this);
}

class LightModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead')
  Color get primaryColor => primary;
  @Deprecated('Use secondary instead')
  Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead')
  Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFF507583);
  late Color secondary = const Color(0xFF18AA99);
  late Color tertiary = const Color(0xFF928163);
  late Color alternate = const Color(0xFFEDE8DF);
  late Color primaryText = const Color(0xFF101518);
  late Color secondaryText = const Color(0xFF57636C);
  late Color primaryBackground = const Color(0xFFFBF9F5);
  late Color secondaryBackground = const Color(0xFFFFFFFF);
  late Color accent1 = const Color(0x7F17191B);
  late Color accent2 = const Color(0x4D18AA99);
  late Color accent3 = const Color(0x4D928163);
  late Color accent4 = const Color(0xB2FFFFFF);
  late Color success = const Color(0xFF16857B);
  late Color warning = const Color(0xFFF3C344);
  late Color error = const Color(0xFFC4454D);
  late Color info = const Color(0xFFFFFFFF);

  late Color customColor1 = const Color(0xFF6CC2BD);
  late Color customColor2 = const Color(0xFF6276FE);
  late Color customColor3 = const Color(0xFF644B25);
  late Color customColor4 = const Color(0xFF7620B3);
  late Color customColor5 = const Color(0xFFB43482);
  late Color customColor6 = const Color(0xFFA70A38);
  late Color customColor7 = const Color(0xFF6084D3);
  late Color imageryNight = const Color(0xFF101714);
  late Color imagerySurface = const Color(0xFF192621);
  late Color imageryTile = const Color(0xFF24342D);
  late Color imageryLine = const Color(0xFF43554C);
  late Color imageryMint = const Color(0xFFC8F3B4);
  late Color imageryCream = const Color(0xFFFFF5DF);
  late Color imageryMuted = const Color(0xFFB8CABF);
  late Color imageryOverlay = const Color(0xEC091410);
  late Color imageryClear = const Color(0x00091410);
  late Color onboardingObsidian = const Color(0xFF0A0F0D);
  late Color onboardingVignetteTop = const Color(0xB80A0F0D);
  late Color onboardingVignetteMid = const Color(0x660A0F0D);
  late Color onboardingVignetteBottom = const Color(0xF20A0F0D);
  late Color onboardingGlass = const Color(0x2BFFF5DF);
  late Color onboardingGlassDark = const Color(0xA6101714);
  late Color onboardingGlassBorder = const Color(0x45FFF5DF);
  late Color onboardingAmber = const Color(0xFFF3B75E);
  late Color onboardingAmberGlow = const Color(0x52F3B75E);
  late Color onboardingMintGlow = const Color(0x4DC8F3B4);
  late Color onboardingMintSoft = const Color(0x26C8F3B4);
  late Color onboardingCardParchment = const Color(0xFFFAF3E6);
  late Color onboardingCardChip = const Color(0xFFE9DFCE);
  late Color onboardingInk = const Color(0xFF141B18);
  late Color onboardingInkMuted = const Color(0xFF54635C);
  late Color onboardingShadow = const Color(0x99050807);
}

abstract class Typography {
  String get displayLargeFamily;
  bool get displayLargeIsCustom;
  TextStyle get displayLarge;
  String get displayMediumFamily;
  bool get displayMediumIsCustom;
  TextStyle get displayMedium;
  String get displaySmallFamily;
  bool get displaySmallIsCustom;
  TextStyle get displaySmall;
  String get headlineLargeFamily;
  bool get headlineLargeIsCustom;
  TextStyle get headlineLarge;
  String get headlineMediumFamily;
  bool get headlineMediumIsCustom;
  TextStyle get headlineMedium;
  String get headlineSmallFamily;
  bool get headlineSmallIsCustom;
  TextStyle get headlineSmall;
  String get titleLargeFamily;
  bool get titleLargeIsCustom;
  TextStyle get titleLarge;
  String get titleMediumFamily;
  bool get titleMediumIsCustom;
  TextStyle get titleMedium;
  String get titleSmallFamily;
  bool get titleSmallIsCustom;
  TextStyle get titleSmall;
  String get labelLargeFamily;
  bool get labelLargeIsCustom;
  TextStyle get labelLarge;
  String get labelMediumFamily;
  bool get labelMediumIsCustom;
  TextStyle get labelMedium;
  String get labelSmallFamily;
  bool get labelSmallIsCustom;
  TextStyle get labelSmall;
  String get bodyLargeFamily;
  bool get bodyLargeIsCustom;
  TextStyle get bodyLarge;
  String get bodyMediumFamily;
  bool get bodyMediumIsCustom;
  TextStyle get bodyMedium;
  String get bodySmallFamily;
  bool get bodySmallIsCustom;
  TextStyle get bodySmall;
  String get onboardingWordHeroFamily;
  bool get onboardingWordHeroIsCustom;
  TextStyle get onboardingWordHero;
  String get onboardingWordMiniFamily;
  bool get onboardingWordMiniIsCustom;
  TextStyle get onboardingWordMini;
  String get onboardingEyebrowFamily;
  bool get onboardingEyebrowIsCustom;
  TextStyle get onboardingEyebrow;
  String get onboardingQuoteFamily;
  bool get onboardingQuoteIsCustom;
  TextStyle get onboardingQuote;
  String get onboardingMicroFamily;
  bool get onboardingMicroIsCustom;
  TextStyle get onboardingMicro;
}

class ThemeTypography extends Typography {
  ThemeTypography(this.theme);

  final FlutterFlowTheme theme;

  String get displayLargeFamily => 'Gendy';
  bool get displayLargeIsCustom => true;
  TextStyle get displayLarge => TextStyle(
        fontFamily: 'Gendy',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 52.0,
      );
  String get displayMediumFamily => 'Gendy';
  bool get displayMediumIsCustom => true;
  TextStyle get displayMedium => TextStyle(
        fontFamily: 'Gendy',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 44.0,
      );
  String get displaySmallFamily => 'Gendy';
  bool get displaySmallIsCustom => true;
  TextStyle get displaySmall => TextStyle(
        fontFamily: 'Gendy',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 36.0,
      );
  String get headlineLargeFamily => 'Gendy';
  bool get headlineLargeIsCustom => true;
  TextStyle get headlineLarge => TextStyle(
        fontFamily: 'Gendy',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 32.0,
      );
  String get headlineMediumFamily => 'Gendy';
  bool get headlineMediumIsCustom => true;
  TextStyle get headlineMedium => TextStyle(
        fontFamily: 'Gendy',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 28.0,
      );
  String get headlineSmallFamily => 'Gendy';
  bool get headlineSmallIsCustom => true;
  TextStyle get headlineSmall => TextStyle(
        fontFamily: 'Gendy',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 24.0,
      );
  String get titleLargeFamily => 'BlauerNue';
  bool get titleLargeIsCustom => true;
  TextStyle get titleLarge => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 22.0,
      );
  String get titleMediumFamily => 'BlauerNue';
  bool get titleMediumIsCustom => true;
  TextStyle get titleMedium => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.info,
        fontWeight: FontWeight.w500,
        fontSize: 18.0,
      );
  String get titleSmallFamily => 'BlauerNue';
  bool get titleSmallIsCustom => true;
  TextStyle get titleSmall => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.info,
        fontWeight: FontWeight.w500,
        fontSize: 16.0,
      );
  String get labelLargeFamily => 'BlauerNue';
  bool get labelLargeIsCustom => true;
  TextStyle get labelLarge => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.secondaryText,
        fontWeight: FontWeight.w500,
        fontSize: 16.0,
      );
  String get labelMediumFamily => 'BlauerNue';
  bool get labelMediumIsCustom => true;
  TextStyle get labelMedium => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.secondaryText,
        fontWeight: FontWeight.w500,
        fontSize: 14.0,
      );
  String get labelSmallFamily => 'BlauerNue';
  bool get labelSmallIsCustom => true;
  TextStyle get labelSmall => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.secondaryText,
        fontWeight: FontWeight.w500,
        fontSize: 12.0,
      );
  String get bodyLargeFamily => 'BlauerNue';
  bool get bodyLargeIsCustom => true;
  TextStyle get bodyLarge => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.primaryText,
        fontWeight: FontWeight.w300,
        fontSize: 16.0,
      );
  String get bodyMediumFamily => 'BlauerNue';
  bool get bodyMediumIsCustom => true;
  TextStyle get bodyMedium => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
      );
  String get bodySmallFamily => 'BlauerNue';
  bool get bodySmallIsCustom => true;
  TextStyle get bodySmall => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
  String get onboardingWordHeroFamily => 'Gendy';
  bool get onboardingWordHeroIsCustom => true;
  TextStyle get onboardingWordHero => TextStyle(
        fontFamily: 'Gendy',
        color: theme.imageryCream,
        fontWeight: FontWeight.normal,
        fontSize: 42.0,
      );
  String get onboardingWordMiniFamily => 'Gendy';
  bool get onboardingWordMiniIsCustom => true;
  TextStyle get onboardingWordMini => TextStyle(
        fontFamily: 'Gendy',
        color: theme.imageryCream,
        fontWeight: FontWeight.normal,
        fontSize: 28.0,
      );
  String get onboardingEyebrowFamily => 'BlauerNue';
  bool get onboardingEyebrowIsCustom => true;
  TextStyle get onboardingEyebrow => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.imageryMint,
        fontWeight: FontWeight.w600,
        fontSize: 11.0,
      );
  String get onboardingQuoteFamily => 'BlauerNue';
  bool get onboardingQuoteIsCustom => true;
  TextStyle get onboardingQuote => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.onboardingInk,
        fontWeight: FontWeight.w500,
        fontSize: 15.0,
      );
  String get onboardingMicroFamily => 'BlauerNue';
  bool get onboardingMicroIsCustom => true;
  TextStyle get onboardingMicro => TextStyle(
        fontFamily: 'BlauerNue',
        color: theme.imageryMuted,
        fontWeight: FontWeight.w500,
        fontSize: 11.0,
      );
}

class FFDesignTokens {
  const FFDesignTokens(this.theme);
  final FlutterFlowTheme theme;
  FFSpacing get spacing => const FFSpacing();
  FFRadius get radius => const FFRadius();
  FFShadows get shadow => FFShadows(theme);
}

class FFSpacing {
  const FFSpacing();
  double get xs => 4.0;
  double get sm => 8.0;
  double get md => 16.0;
  double get lg => 24.0;
  double get xl => 32.0;
}

class FFRadius {
  const FFRadius();
  double get sm => 8.0;
  double get md => 16.0;
  double get lg => 24.0;
  double get full => 9999.0;
}

class FFShadows {
  const FFShadows(this.theme);
  final FlutterFlowTheme theme;
  BoxShadow get sm => const BoxShadow(
      blurRadius: 3.0,
      color: Color(0x1A000000),
      offset: Offset(0.0, 1.0),
      spreadRadius: 0.0);
  BoxShadow get md => const BoxShadow(
      blurRadius: 6.0,
      color: Color(0x1A000000),
      offset: Offset(0.0, 3.0),
      spreadRadius: 0.0);
  BoxShadow get lg => const BoxShadow(
      blurRadius: 15.0,
      color: Color(0x1A000000),
      offset: Offset(0.0, 8.0),
      spreadRadius: 0.0);
  BoxShadow get xl => const BoxShadow(
      blurRadius: 25.0,
      color: Color(0x1A000000),
      offset: Offset(0.0, 16.0),
      spreadRadius: 0.0);
}

extension TextStyleHelper on TextStyle {
  TextStyle override({
    TextStyle? font,
    String? fontFamily,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    FontStyle? fontStyle,
    bool useGoogleFonts = false,
    TextDecoration? decoration,
    double? lineHeight,
    List<Shadow>? shadows,
    String? package,
  }) {
    if (useGoogleFonts && fontFamily != null && fontFamily.isNotEmpty) {
      font = GoogleFonts.getFont(fontFamily,
          fontWeight: fontWeight ?? this.fontWeight,
          fontStyle: fontStyle ?? this.fontStyle);
    }

    return font != null
        ? font.copyWith(
            color: color ?? this.color,
            fontSize: fontSize ?? this.fontSize,
            letterSpacing: letterSpacing ?? this.letterSpacing,
            fontWeight: fontWeight ?? this.fontWeight,
            fontStyle: fontStyle ?? this.fontStyle,
            decoration: decoration,
            height: lineHeight,
            shadows: shadows,
          )
        : copyWith(
            fontFamily: fontFamily,
            package: package,
            color: color,
            fontSize: fontSize,
            letterSpacing: letterSpacing,
            fontWeight: fontWeight,
            fontStyle: fontStyle,
            decoration: decoration,
            height: lineHeight,
            shadows: shadows,
          );
  }
}
