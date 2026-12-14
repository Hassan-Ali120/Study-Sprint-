import 'package:flutter/material.dart';

class AppTheme {
  //══════════════════════════════════════════════════════════════
  // Brand Colors
  //══════════════════════════════════════════════════════════════

  static const Color primary = Color(0xFF8B5CF6); // Modern Purple
  static const Color secondary = Color(0xFF6366F1); // Indigo
  static const Color accent = Color(0xFFA78BFA);

  //══════════════════════════════════════════════════════════════
  // Backgrounds
  //══════════════════════════════════════════════════════════════

  static const Color lightBg = Color(0xFFF8F7FF);
  static const Color bgLight = Color(0xFFF8F7FF);

  static const Color darkBg = Color(0xFF111827);
  static const Color darkCard = Color(0xFF1E293B);

  static const Color cardWhite = Color(0xFF1E293B);

  //══════════════════════════════════════════════════════════════
  // Text
  //══════════════════════════════════════════════════════════════

  static const Color textDark = Color(0xFFF8FAFC);
  static const Color textMuted = Color(0xFFCBD5E1);

  static const Color borderGrey = Color(0xFF334155);

  //══════════════════════════════════════════════════════════════
  // Status Colors
  //══════════════════════════════════════════════════════════════

  static const Color urgent = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color success = Color(0xFF10B981);
  static const Color neutral = Color(0xFF94A3B8);

  //══════════════════════════════════════════════════════════════
  // Drawer Colors
  //══════════════════════════════════════════════════════════════

  static const Color profileColor = Color(0xFFB794F4);
  static const Color profileBg = Color(0xFF2A1F45);

  static const Color timetableColor = Color(0xFFF472B6);
  static const Color timetableBg = Color(0xFF3A1F3B);

  static const Color coursesColor = Color(0xFF60A5FA);
  static const Color coursesBg = Color(0xFF1E3A5F);

  static const Color assignmentsColor = Color(0xFF34D399);
  static const Color assignmentsBg = Color(0xFF173F36);

  static const Color notificationsColor = Color(0xFFFBBF24);
  static const Color notificationsBg = Color(0xFF4A3613);

  static const Color backupColor = Color(0xFFCBD5E1);
  static const Color backupBg = Color(0xFF263243);

  static const Color logoutColor = Color(0xFFF87171);
  static const Color logoutBg = Color(0xFF4B1F26);

  static const Color settingsColor = Color(0xFFE2E8F0);
  static const Color settingsBg = Color(0xFF263243);

  //══════════════════════════════════════════════════════════════
  // Text Styles
  //══════════════════════════════════════════════════════════════

  static const TextStyle sectionLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: textMuted,
    letterSpacing: 0.8,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: textDark,
  );

  static const TextStyle cardSubtitle = TextStyle(
    fontSize: 12,
    color: textMuted,
  );

  static const TextStyle pageTitleStyle = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 18,
  );

  //══════════════════════════════════════════════════════════════
  // Decorations
  //══════════════════════════════════════════════════════════════

  static BoxDecoration get cardDecoration => BoxDecoration(
        color: darkCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: primary,
        ),
        boxShadow: [
          BoxShadow(
            color: primary,
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      );

  static BoxDecoration get lightCardDecoration => BoxDecoration(
        color: darkCard,
        borderRadius: BorderRadius.circular(18),
      );

  //══════════════════════════════════════════════════════════════
  // Theme
  //══════════════════════════════════════════════════════════════

  static ThemeData get themeData => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,

        scaffoldBackgroundColor: darkBg,

        colorScheme: const ColorScheme.dark(
          primary: primary,
          secondary: secondary,
          surface: darkCard,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.white,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: darkBg,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(
            color: Colors.white,
          ),
          titleTextStyle: pageTitleStyle,
        ),

        cardColor: darkCard,

        dividerColor: borderGrey,

        iconTheme: const IconThemeData(
          color: accent,
        ),

        bottomNavigationBarTheme:
            const BottomNavigationBarThemeData(
          backgroundColor: darkCard,
          selectedItemColor: primary,
          unselectedItemColor: Colors.grey,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
        ),

        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          backgroundColor: primary,
          foregroundColor: Colors.white,
        ),

        chipTheme: ChipThemeData(
          backgroundColor: primary,
          labelStyle: const TextStyle(
            color: Colors.white,
          ),
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: darkCard,

          hintStyle: const TextStyle(
            color: Colors.grey,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: borderGrey,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: primary,
              width: 2,
            ),
          ),

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      );
}