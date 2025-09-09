import 'package:flutter/material.dart';

mixin ColorPalette {
  // Original colors (maintained for compatibility)
  static const Color aquaHaze = Color(0xffeff5f4);
  static const Color pacificBlue = Color(0xff4e54c8);
  static const Color white = Color(0xffffffff);
  static const Color mandy = Color(0xffe75757);
  static const Color timberGreen = Color(0xff1a2e35);
  static const Color nileBlue = Color(0xff1a535c);
  static const Color bondyBlue = Color(0xff0096a5);
  static const Color geyser = Color(0xffd5e2e3);

  // Modern Material 3 Color Palette
  static const Color primary = Color(0xff6750a4);
  static const Color primaryContainer = Color(0xffe9ddff);
  static const Color onPrimary = Color(0xffffffff);
  static const Color onPrimaryContainer = Color(0xff22005d);
  
  static const Color secondary = Color(0xff625b71);
  static const Color secondaryContainer = Color(0xffe8def8);
  static const Color onSecondary = Color(0xffffffff);
  static const Color onSecondaryContainer = Color(0xff1e192b);
  
  static const Color tertiary = Color(0xff7e5260);
  static const Color tertiaryContainer = Color(0xffffd9e3);
  static const Color onTertiary = Color(0xffffffff);
  static const Color onTertiaryContainer = Color(0xff31101d);
  
  static const Color error = Color(0xffba1a1a);
  static const Color errorContainer = Color(0xffffdad6);
  static const Color onError = Color(0xffffffff);
  static const Color onErrorContainer = Color(0xff410002);
  
  static const Color background = Color(0xfffffbff);
  static const Color onBackground = Color(0xff1c1b1e);
  static const Color surface = Color(0xfffffbff);
  static const Color onSurface = Color(0xff1c1b1e);
  
  static const Color surfaceVariant = Color(0xffe7e0eb);
  static const Color onSurfaceVariant = Color(0xff49454e);
  static const Color outline = Color(0xff7a757f);
  static const Color outlineVariant = Color(0xffcac4cf);
  
  static const Color shadow = Color(0xff000000);
  static const Color scrim = Color(0xff000000);
  static const Color inverseSurface = Color(0xff313033);
  static const Color onInverseSurface = Color(0xfff4eff4);
  static const Color inversePrimary = Color(0xffd0bcff);
  
  // Glass morphism and modern effects
  static const Color glassMorphism = Color(0x33ffffff);
  static const Color glassMorphismDark = Color(0x1a000000);
  
  // Gradient definitions
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xff6750a4), Color(0xff8b5cf6)],
  );
  
  static const LinearGradient surfaceGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xfffffbff), Color(0xfff8f4ff)],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xffffffff), Color(0xfff7f4ff)],
  );
  
  // Success and warning colors
  static const Color success = Color(0xff4caf50);
  static const Color successContainer = Color(0xffe8f5e8);
  static const Color warning = Color(0xffff9800);
  static const Color warningContainer = Color(0xfffff3e0);
  static const Color info = Color(0xff2196f3);
  static const Color infoContainer = Color(0xffe3f2fd);
}
