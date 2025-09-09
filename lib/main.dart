import 'package:flutter/material.dart';
import 'package:smart_inventory/screens/splash_screen/SplashScreen.dart';
import 'package:smart_inventory/utils/color_palette.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Inventory',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: ColorPalette.primary,
          onPrimary: ColorPalette.onPrimary,
          primaryContainer: ColorPalette.primaryContainer,
          onPrimaryContainer: ColorPalette.onPrimaryContainer,
          secondary: ColorPalette.secondary,
          onSecondary: ColorPalette.onSecondary,
          secondaryContainer: ColorPalette.secondaryContainer,
          onSecondaryContainer: ColorPalette.onSecondaryContainer,
          tertiary: ColorPalette.tertiary,
          onTertiary: ColorPalette.onTertiary,
          tertiaryContainer: ColorPalette.tertiaryContainer,
          onTertiaryContainer: ColorPalette.onTertiaryContainer,
          error: ColorPalette.error,
          onError: ColorPalette.onError,
          errorContainer: ColorPalette.errorContainer,
          onErrorContainer: ColorPalette.onErrorContainer,
          background: ColorPalette.background,
          onBackground: ColorPalette.onBackground,
          surface: ColorPalette.surface,
          onSurface: ColorPalette.onSurface,
          surfaceVariant: ColorPalette.surfaceVariant,
          onSurfaceVariant: ColorPalette.onSurfaceVariant,
          outline: ColorPalette.outline,
          outlineVariant: ColorPalette.outlineVariant,
          shadow: ColorPalette.shadow,
          scrim: ColorPalette.scrim,
          inverseSurface: ColorPalette.inverseSurface,
          onInverseSurface: ColorPalette.onInverseSurface,
          inversePrimary: ColorPalette.inversePrimary,
        ),
        // Modern typography
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 57,
            fontWeight: FontWeight.w400,
            letterSpacing: -0.25,
            color: ColorPalette.onBackground,
          ),
          displayMedium: TextStyle(
            fontSize: 45,
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: ColorPalette.onBackground,
          ),
          displaySmall: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: ColorPalette.onBackground,
          ),
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: ColorPalette.onBackground,
          ),
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: ColorPalette.onBackground,
          ),
          headlineSmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: ColorPalette.onBackground,
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
            color: ColorPalette.onBackground,
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.15,
            color: ColorPalette.onBackground,
          ),
          titleSmall: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.1,
            color: ColorPalette.onBackground,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
            color: ColorPalette.onBackground,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.25,
            color: ColorPalette.onBackground,
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.4,
            color: ColorPalette.onBackground,
          ),
          labelLarge: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.1,
            color: ColorPalette.onBackground,
          ),
          labelMedium: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
            color: ColorPalette.onBackground,
          ),
          labelSmall: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
            color: ColorPalette.onBackground,
          ),
        ),
        // Modern card theme
        cardTheme: CardThemeData(
          elevation: 3,
          surfaceTintColor: ColorPalette.primary,
          shadowColor: ColorPalette.shadow.withOpacity(0.1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        // Modern elevated button theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 3,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        // Modern floating action button theme
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
        // Modern app bar theme
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
          foregroundColor: ColorPalette.onBackground,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

