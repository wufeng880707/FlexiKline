import "package:flutter/material.dart";

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  static MaterialScheme lightScheme() {
    return const MaterialScheme(
      brightness: Brightness.light,
      primary: Color(0xFF000000),
      surfaceTint: Color(0xFF5E5E5E),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFF262626),
      onPrimaryContainer: Color(0xFFB1B1B1),
      secondary: Color(0xFF5E5E5E),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFE6E6E6),
      onSecondaryContainer: Color(0xFF4A4A4A),
      tertiary: Color(0xFF000000),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFF262626),
      onTertiaryContainer: Color(0xFFB1B1B1),
      error: Color(0xFFBA1A1A),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      background: Color(0xFFF9F9F9),
      onBackground: Color(0xFF1B1B1B),
      surface: Color(0xFFF9F9F9),
      onSurface: Color(0xFF1B1B1B),
      surfaceVariant: Color(0xFFEBE0E1),
      onSurfaceVariant: Color(0xFF4C4546),
      outline: Color(0xFF7E7576),
      outlineVariant: Color(0xFFCFC4C5),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF303030),
      inverseOnSurface: Color(0xFFF1F1F1),
      inversePrimary: Color(0xFFC6C6C6),
      primaryFixed: Color(0xFFE2E2E2),
      onPrimaryFixed: Color(0xFF1B1B1B),
      primaryFixedDim: Color(0xFFC6C6C6),
      onPrimaryFixedVariant: Color(0xFF474747),
      secondaryFixed: Color(0xFFE2E2E2),
      onSecondaryFixed: Color(0xFF1B1B1B),
      secondaryFixedDim: Color(0xFFC6C6C6),
      onSecondaryFixedVariant: Color(0xFF474747),
      tertiaryFixed: Color(0xFFE2E2E2),
      onTertiaryFixed: Color(0xFF1B1B1B),
      tertiaryFixedDim: Color(0xFFC6C6C6),
      onTertiaryFixedVariant: Color(0xFF474747),
      surfaceDim: Color(0xFFDADADA),
      surfaceBright: Color(0xFFF9F9F9),
      surfaceContainerLowest: Color(0xFFFFFFFF),
      surfaceContainerLow: Color(0xFFF3F3F3),
      surfaceContainer: Color(0xFFEEEEEE),
      surfaceContainerHigh: Color(0xFFE8E8E8),
      surfaceContainerHighest: Color(0xFFE2E2E2),
    );
  }

  ThemeData light() {
    return theme(lightScheme().toColorScheme());
  }

  static MaterialScheme lightMediumContrastScheme() {
    return const MaterialScheme(
      brightness: Brightness.light,
      primary: Color(0xFF000000),
      surfaceTint: Color(0xFF5E5E5E),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFF262626),
      onPrimaryContainer: Color(0xFFDCDCDC),
      secondary: Color(0xFF434343),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFF747474),
      onSecondaryContainer: Color(0xFFFFFFFF),
      tertiary: Color(0xFF000000),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFF262626),
      onTertiaryContainer: Color(0xFFDCDCDC),
      error: Color(0xFF8C0009),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFDA342E),
      onErrorContainer: Color(0xFFFFFFFF),
      background: Color(0xFFF9F9F9),
      onBackground: Color(0xFF1B1B1B),
      surface: Color(0xFFF9F9F9),
      onSurface: Color(0xFF1B1B1B),
      surfaceVariant: Color(0xFFEBE0E1),
      onSurfaceVariant: Color(0xFF484142),
      outline: Color(0xFF655D5E),
      outlineVariant: Color(0xFF81787A),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF303030),
      inverseOnSurface: Color(0xFFF1F1F1),
      inversePrimary: Color(0xFFC6C6C6),
      primaryFixed: Color(0xFF747474),
      onPrimaryFixed: Color(0xFFFFFFFF),
      primaryFixedDim: Color(0xFF5C5C5C),
      onPrimaryFixedVariant: Color(0xFFFFFFFF),
      secondaryFixed: Color(0xFF747474),
      onSecondaryFixed: Color(0xFFFFFFFF),
      secondaryFixedDim: Color(0xFF5C5C5C),
      onSecondaryFixedVariant: Color(0xFFFFFFFF),
      tertiaryFixed: Color(0xFF747474),
      onTertiaryFixed: Color(0xFFFFFFFF),
      tertiaryFixedDim: Color(0xFF5C5C5C),
      onTertiaryFixedVariant: Color(0xFFFFFFFF),
      surfaceDim: Color(0xFFDADADA),
      surfaceBright: Color(0xFFF9F9F9),
      surfaceContainerLowest: Color(0xFFFFFFFF),
      surfaceContainerLow: Color(0xFFF3F3F3),
      surfaceContainer: Color(0xFFEEEEEE),
      surfaceContainerHigh: Color(0xFFE8E8E8),
      surfaceContainerHighest: Color(0xFFE2E2E2),
    );
  }

  ThemeData lightMediumContrast() {
    return theme(lightMediumContrastScheme().toColorScheme());
  }

  static MaterialScheme lightHighContrastScheme() {
    return const MaterialScheme(
      brightness: Brightness.light,
      primary: Color(0xFF000000),
      surfaceTint: Color(0xFF5E5E5E),
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFF262626),
      onPrimaryContainer: Color(0xFFFFFFFF),
      secondary: Color(0xFF222222),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFF434343),
      onSecondaryContainer: Color(0xFFFFFFFF),
      tertiary: Color(0xFF000000),
      onTertiary: Color(0xFFFFFFFF),
      tertiaryContainer: Color(0xFF262626),
      onTertiaryContainer: Color(0xFFFFFFFF),
      error: Color(0xFF4E0002),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFF8C0009),
      onErrorContainer: Color(0xFFFFFFFF),
      background: Color(0xFFF9F9F9),
      onBackground: Color(0xFF1B1B1B),
      surface: Color(0xFFF9F9F9),
      onSurface: Color(0xFF000000),
      surfaceVariant: Color(0xFFEBE0E1),
      onSurfaceVariant: Color(0xFF282224),
      outline: Color(0xFF484142),
      outlineVariant: Color(0xFF484142),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF303030),
      inverseOnSurface: Color(0xFFFFFFFF),
      inversePrimary: Color(0xFFECECEC),
      primaryFixed: Color(0xFF434343),
      onPrimaryFixed: Color(0xFFFFFFFF),
      primaryFixedDim: Color(0xFF2D2D2D),
      onPrimaryFixedVariant: Color(0xFFFFFFFF),
      secondaryFixed: Color(0xFF434343),
      onSecondaryFixed: Color(0xFFFFFFFF),
      secondaryFixedDim: Color(0xFF2D2D2D),
      onSecondaryFixedVariant: Color(0xFFFFFFFF),
      tertiaryFixed: Color(0xFF434343),
      onTertiaryFixed: Color(0xFFFFFFFF),
      tertiaryFixedDim: Color(0xFF2D2D2D),
      onTertiaryFixedVariant: Color(0xFFFFFFFF),
      surfaceDim: Color(0xFFDADADA),
      surfaceBright: Color(0xFFF9F9F9),
      surfaceContainerLowest: Color(0xFFFFFFFF),
      surfaceContainerLow: Color(0xFFF3F3F3),
      surfaceContainer: Color(0xFFEEEEEE),
      surfaceContainerHigh: Color(0xFFE8E8E8),
      surfaceContainerHighest: Color(0xFFE2E2E2),
    );
  }

  ThemeData lightHighContrast() {
    return theme(lightHighContrastScheme().toColorScheme());
  }

  static MaterialScheme darkScheme() {
    return const MaterialScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFC6C6C6),
      surfaceTint: Color(0xFFC6C6C6),
      onPrimary: Color(0xFF303030),
      primaryContainer: Color(0xFF000000),
      onPrimaryContainer: Color(0xFF969696),
      secondary: Color(0xFFC6C6C6),
      onSecondary: Color(0xFF303030),
      secondaryContainer: Color(0xFF3D3D3D),
      onSecondaryContainer: Color(0xFFD1D1D1),
      tertiary: Color(0xFFC6C6C6),
      onTertiary: Color(0xFF303030),
      tertiaryContainer: Color(0xFF000000),
      onTertiaryContainer: Color(0xFF969696),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
      errorContainer: Color(0xFF93000A),
      onErrorContainer: Color(0xFFFFDAD6),
      background: Color(0xFF131313),
      onBackground: Color(0xFFE2E2E2),
      surface: Color(0xFF131313),
      onSurface: Color(0xFFE2E2E2),
      surfaceVariant: Color(0xFF4C4546),
      onSurfaceVariant: Color(0xFFCFC4C5),
      outline: Color(0xFF988E90),
      outlineVariant: Color(0xFF4C4546),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFFE2E2E2),
      inverseOnSurface: Color(0xFF303030),
      inversePrimary: Color(0xFF5E5E5E),
      primaryFixed: Color(0xFFE2E2E2),
      onPrimaryFixed: Color(0xFF1B1B1B),
      primaryFixedDim: Color(0xFFC6C6C6),
      onPrimaryFixedVariant: Color(0xFF474747),
      secondaryFixed: Color(0xFFE2E2E2),
      onSecondaryFixed: Color(0xFF1B1B1B),
      secondaryFixedDim: Color(0xFFC6C6C6),
      onSecondaryFixedVariant: Color(0xFF474747),
      tertiaryFixed: Color(0xFFE2E2E2),
      onTertiaryFixed: Color(0xFF1B1B1B),
      tertiaryFixedDim: Color(0xFFC6C6C6),
      onTertiaryFixedVariant: Color(0xFF474747),
      surfaceDim: Color(0xFF131313),
      surfaceBright: Color(0xFF393939),
      surfaceContainerLowest: Color(0xFF0E0E0E),
      surfaceContainerLow: Color(0xFF1B1B1B),
      surfaceContainer: Color(0xFF1F1F1F),
      surfaceContainerHigh: Color(0xFF2A2A2A),
      surfaceContainerHighest: Color(0xFF353535),
    );
  }

  ThemeData dark() {
    return theme(darkScheme().toColorScheme());
  }

  static MaterialScheme darkMediumContrastScheme() {
    return const MaterialScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFCBCBCB),
      surfaceTint: Color(0xFFC6C6C6),
      onPrimary: Color(0xFF161616),
      primaryContainer: Color(0xFF919191),
      onPrimaryContainer: Color(0xFF000000),
      secondary: Color(0xFFCBCBCB),
      onSecondary: Color(0xFF161616),
      secondaryContainer: Color(0xFF919191),
      onSecondaryContainer: Color(0xFF000000),
      tertiary: Color(0xFFCBCBCB),
      onTertiary: Color(0xFF161616),
      tertiaryContainer: Color(0xFF919191),
      onTertiaryContainer: Color(0xFF000000),
      error: Color(0xFFFFBAB1),
      onError: Color(0xFF370001),
      errorContainer: Color(0xFFFF5449),
      onErrorContainer: Color(0xFF000000),
      background: Color(0xFF131313),
      onBackground: Color(0xFFE2E2E2),
      surface: Color(0xFF131313),
      onSurface: Color(0xFFFBFBFB),
      surfaceVariant: Color(0xFF4C4546),
      onSurfaceVariant: Color(0xFFD3C8C9),
      outline: Color(0xFFAAA0A2),
      outlineVariant: Color(0xFF8A8182),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFFE2E2E2),
      inverseOnSurface: Color(0xFF2A2A2A),
      inversePrimary: Color(0xFF484848),
      primaryFixed: Color(0xFFE2E2E2),
      onPrimaryFixed: Color(0xFF111111),
      primaryFixedDim: Color(0xFFC6C6C6),
      onPrimaryFixedVariant: Color(0xFF363636),
      secondaryFixed: Color(0xFFE2E2E2),
      onSecondaryFixed: Color(0xFF111111),
      secondaryFixedDim: Color(0xFFC6C6C6),
      onSecondaryFixedVariant: Color(0xFF363636),
      tertiaryFixed: Color(0xFFE2E2E2),
      onTertiaryFixed: Color(0xFF111111),
      tertiaryFixedDim: Color(0xFFC6C6C6),
      onTertiaryFixedVariant: Color(0xFF363636),
      surfaceDim: Color(0xFF131313),
      surfaceBright: Color(0xFF393939),
      surfaceContainerLowest: Color(0xFF0E0E0E),
      surfaceContainerLow: Color(0xFF1B1B1B),
      surfaceContainer: Color(0xFF1F1F1F),
      surfaceContainerHigh: Color(0xFF2A2A2A),
      surfaceContainerHighest: Color(0xFF353535),
    );
  }

  ThemeData darkMediumContrast() {
    return theme(darkMediumContrastScheme().toColorScheme());
  }

  static MaterialScheme darkHighContrastScheme() {
    return const MaterialScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFFBFBFB),
      surfaceTint: Color(0xFFC6C6C6),
      onPrimary: Color(0xFF000000),
      primaryContainer: Color(0xFFCBCBCB),
      onPrimaryContainer: Color(0xFF000000),
      secondary: Color(0xFFFBFBFB),
      onSecondary: Color(0xFF000000),
      secondaryContainer: Color(0xFFCBCBCB),
      onSecondaryContainer: Color(0xFF000000),
      tertiary: Color(0xFFFBFBFB),
      onTertiary: Color(0xFF000000),
      tertiaryContainer: Color(0xFFCBCBCB),
      onTertiaryContainer: Color(0xFF000000),
      error: Color(0xFFFFF9F9),
      onError: Color(0xFF000000),
      errorContainer: Color(0xFFFFBAB1),
      onErrorContainer: Color(0xFF000000),
      background: Color(0xFF131313),
      onBackground: Color(0xFFE2E2E2),
      surface: Color(0xFF131313),
      onSurface: Color(0xFFFFFFFF),
      surfaceVariant: Color(0xFF4C4546),
      onSurfaceVariant: Color(0xFFFFF9F9),
      outline: Color(0xFFD3C8C9),
      outlineVariant: Color(0xFFD3C8C9),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFFE2E2E2),
      inverseOnSurface: Color(0xFF000000),
      inversePrimary: Color(0xFF2A2A2A),
      primaryFixed: Color(0xFFE7E7E7),
      onPrimaryFixed: Color(0xFF000000),
      primaryFixedDim: Color(0xFFCBCBCB),
      onPrimaryFixedVariant: Color(0xFF161616),
      secondaryFixed: Color(0xFFE7E7E7),
      onSecondaryFixed: Color(0xFF000000),
      secondaryFixedDim: Color(0xFFCBCBCB),
      onSecondaryFixedVariant: Color(0xFF161616),
      tertiaryFixed: Color(0xFFE7E7E7),
      onTertiaryFixed: Color(0xFF000000),
      tertiaryFixedDim: Color(0xFFCBCBCB),
      onTertiaryFixedVariant: Color(0xFF161616),
      surfaceDim: Color(0xFF131313),
      surfaceBright: Color(0xFF393939),
      surfaceContainerLowest: Color(0xFF0E0E0E),
      surfaceContainerLow: Color(0xFF1B1B1B),
      surfaceContainer: Color(0xFF1F1F1F),
      surfaceContainerHigh: Color(0xFF2A2A2A),
      surfaceContainerHighest: Color(0xFF353535),
    );
  }

  ThemeData darkHighContrast() {
    return theme(darkHighContrastScheme().toColorScheme());
  }

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
        useMaterial3: true,
        brightness: colorScheme.brightness,
        colorScheme: colorScheme,
        textTheme: textTheme.apply(
          bodyColor: colorScheme.onSurface,
          displayColor: colorScheme.onSurface,
        ),
        scaffoldBackgroundColor: colorScheme.surface,
        canvasColor: colorScheme.surface,
      );

  /// Custom Color 1
  static const customColor1 = ExtendedColor(
    seed: Color(0xFF02C19A),
    value: Color(0xFF02C19A),
    light: ColorFamily(
      color: Color(0xFF006B55),
      onColor: Color(0xFFFFFFFF),
      colorContainer: Color(0xFF27CDA5),
      onColorContainer: Color(0xFF003025),
    ),
    lightMediumContrast: ColorFamily(
      color: Color(0xFF006B55),
      onColor: Color(0xFFFFFFFF),
      colorContainer: Color(0xFF27CDA5),
      onColorContainer: Color(0xFF003025),
    ),
    lightHighContrast: ColorFamily(
      color: Color(0xFF006B55),
      onColor: Color(0xFFFFFFFF),
      colorContainer: Color(0xFF27CDA5),
      onColorContainer: Color(0xFF003025),
    ),
    dark: ColorFamily(
      color: Color(0xFF4AE4BA),
      onColor: Color(0xFF00382B),
      colorContainer: Color(0xFF00B993),
      onColorContainer: Color(0xFF001C14),
    ),
    darkMediumContrast: ColorFamily(
      color: Color(0xFF4AE4BA),
      onColor: Color(0xFF00382B),
      colorContainer: Color(0xFF00B993),
      onColorContainer: Color(0xFF001C14),
    ),
    darkHighContrast: ColorFamily(
      color: Color(0xFF4AE4BA),
      onColor: Color(0xFF00382B),
      colorContainer: Color(0xFF00B993),
      onColorContainer: Color(0xFF001C14),
    ),
  );

  List<ExtendedColor> get extendedColors => [
        customColor1,
      ];
}

class MaterialScheme {
  const MaterialScheme({
    required this.brightness,
    required this.primary,
    required this.surfaceTint,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.onSurface,
    required this.surfaceVariant,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.shadow,
    required this.scrim,
    required this.inverseSurface,
    required this.inverseOnSurface,
    required this.inversePrimary,
    required this.primaryFixed,
    required this.onPrimaryFixed,
    required this.primaryFixedDim,
    required this.onPrimaryFixedVariant,
    required this.secondaryFixed,
    required this.onSecondaryFixed,
    required this.secondaryFixedDim,
    required this.onSecondaryFixedVariant,
    required this.tertiaryFixed,
    required this.onTertiaryFixed,
    required this.tertiaryFixedDim,
    required this.onTertiaryFixedVariant,
    required this.surfaceDim,
    required this.surfaceBright,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
  });

  final Brightness brightness;
  final Color primary;
  final Color surfaceTint;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color onSecondary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color tertiary;
  final Color onTertiary;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color onSurface;
  final Color surfaceVariant;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;
  final Color shadow;
  final Color scrim;
  final Color inverseSurface;
  final Color inverseOnSurface;
  final Color inversePrimary;
  final Color primaryFixed;
  final Color onPrimaryFixed;
  final Color primaryFixedDim;
  final Color onPrimaryFixedVariant;
  final Color secondaryFixed;
  final Color onSecondaryFixed;
  final Color secondaryFixedDim;
  final Color onSecondaryFixedVariant;
  final Color tertiaryFixed;
  final Color onTertiaryFixed;
  final Color tertiaryFixedDim;
  final Color onTertiaryFixedVariant;
  final Color surfaceDim;
  final Color surfaceBright;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;
}

extension MaterialSchemeUtils on MaterialScheme {
  ColorScheme toColorScheme() {
    return ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      onPrimaryContainer: onPrimaryContainer,
      secondary: secondary,
      onSecondary: onSecondary,
      secondaryContainer: secondaryContainer,
      onSecondaryContainer: onSecondaryContainer,
      tertiary: tertiary,
      onTertiary: onTertiary,
      tertiaryContainer: tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer,
      error: error,
      onError: onError,
      errorContainer: errorContainer,
      onErrorContainer: onErrorContainer,
      surface: surface,
      onSurface: onSurface,
      surfaceContainerHighest: surfaceVariant,
      onSurfaceVariant: onSurfaceVariant,
      outline: outline,
      outlineVariant: outlineVariant,
      shadow: shadow,
      scrim: scrim,
      inverseSurface: inverseSurface,
      onInverseSurface: inverseOnSurface,
      inversePrimary: inversePrimary,
    );
  }
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}
