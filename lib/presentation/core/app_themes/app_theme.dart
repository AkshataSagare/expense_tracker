import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // ---------------------------------------------------------------------------
  // Brand colors - SAME in both light and dark mode
  // ---------------------------------------------------------------------------

  static const Color _primary = Color(0xFF673AB7);
  static const Color _primaryDark = Color(0xFF4527A0);
  //static const Color _primaryLight = Color(0xFF9575CD);
  static const Color _primaryTint = Color(0xFFF3EFFB);

  // ---------------------------------------------------------------------------
  // Semantic colors - SAME in both modes
  // ---------------------------------------------------------------------------

  static const Color _income = Color(0xFF2E7D32);
  static const Color _expense = Color(0xFFD32F2F);
  static const Color _warning = Color(0xFFF9A825);

  // ---------------------------------------------------------------------------
  // Light mode
  // ---------------------------------------------------------------------------

  static const Color _backgroundLight = Color(0xFFF8F7FC);
  static const Color _surfaceLight = Color(0xFFFFFFFF);
  static const Color _surfaceRaisedLight = Color(0xFFFFFFFF);
  static const Color _borderLight = Color(0xFFE7E2EF);

  static const Color _textPrimaryLight = Color(0xFF1F1B24);
  static const Color _textSecondaryLight = Color(0xFF6F6878);
  static const Color _textMutedLight = Color(0xFF9A94A3);

  // ---------------------------------------------------------------------------
  // Dark mode
  // ---------------------------------------------------------------------------

  static const Color _backgroundDark = Color(0xFF100D14);
  static const Color _surfaceDark = Color(0xFF18141F);
  static const Color _surfaceRaisedDark = Color(0xFF211B2A);
  static const Color _borderDark = Color(0xFF332B3D);

  static const Color _textPrimaryDark = Color(0xFFF5F1FA);
  static const Color _textSecondaryDark = Color(0xFFB9B1C4);
  static const Color _textMutedDark = Color(0xFF81798B);

  // ---------------------------------------------------------------------------
  // Public themes
  // ---------------------------------------------------------------------------

  static ThemeData get light => _buildTheme(
    brightness: Brightness.light,
    background: _backgroundLight,
    surface: _surfaceLight,
    surfaceRaised: _surfaceRaisedLight,
    border: _borderLight,
    textPrimary: _textPrimaryLight,
    textSecondary: _textSecondaryLight,
    textMuted: _textMutedLight,
  );

  static ThemeData get dark => _buildTheme(
    brightness: Brightness.dark,
    background: _backgroundDark,
    surface: _surfaceDark,
    surfaceRaised: _surfaceRaisedDark,
    border: _borderDark,
    textPrimary: _textPrimaryDark,
    textSecondary: _textSecondaryDark,
    textMuted: _textMutedDark,
  );

  // ---------------------------------------------------------------------------
  // Builder
  // ---------------------------------------------------------------------------

  static ThemeData _buildTheme({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color surfaceRaised,
    required Color border,
    required Color textPrimary,
    required Color textSecondary,
    required Color textMuted,
  }) {
    final bool isDark = brightness == Brightness.dark;

    final ColorScheme colorScheme = ColorScheme(
      brightness: brightness,

      // SAME DEEP PURPLE IN BOTH MODES
      primary: _primary,
      onPrimary: Colors.white,

      primaryContainer: isDark ? const Color(0xFF321B55) : _primaryTint,
      onPrimaryContainer: isDark ? Colors.white : _primaryDark,

      secondary: _primary,
      onSecondary: Colors.white,

      secondaryContainer: isDark ? const Color(0xFF321B55) : _primaryTint,
      onSecondaryContainer: isDark ? Colors.white : _primaryDark,

      error: _expense,
      onError: Colors.white,

      surface: surface,
      onSurface: textPrimary,

      surfaceContainerHighest: surfaceRaised,
      onSurfaceVariant: textSecondary,

      outline: border,
      outlineVariant: border,
    );

    final TextTheme baseTextTheme = ThemeData(brightness: brightness).textTheme;

    final TextTheme textTheme = baseTextTheme
        .apply(bodyColor: textPrimary, displayColor: textPrimary)
        .copyWith(
          headlineMedium: baseTextTheme.headlineMedium?.copyWith(
            color: textPrimary,
            fontWeight: FontWeight.w800,
          ),
          titleLarge: baseTextTheme.titleLarge?.copyWith(
            color: textPrimary,
            fontWeight: FontWeight.w700,
          ),
          titleMedium: baseTextTheme.titleMedium?.copyWith(
            color: textPrimary,
            fontWeight: FontWeight.w600,
          ),
          bodyMedium: baseTextTheme.bodyMedium?.copyWith(color: textPrimary),
          bodySmall: baseTextTheme.bodySmall?.copyWith(color: textSecondary),
          labelSmall: baseTextTheme.labelSmall?.copyWith(color: textMuted),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,

      colorScheme: colorScheme,

      scaffoldBackgroundColor: background,
      canvasColor: background,
      dividerColor: border,

      fontFamily: 'Inter',
      textTheme: textTheme,

      // -----------------------------------------------------------------------
      // App Bar
      // -----------------------------------------------------------------------
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        iconTheme: IconThemeData(color: textPrimary),
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),

      // -----------------------------------------------------------------------
      // Elevated Button
      // -----------------------------------------------------------------------
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: border,
          disabledForegroundColor: textMuted,
          minimumSize: const Size.fromHeight(52),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),

      // -----------------------------------------------------------------------
      // Outlined Button
      // -----------------------------------------------------------------------
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _primary,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: _primary, width: 1.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),

      // -----------------------------------------------------------------------
      // Text Button
      // -----------------------------------------------------------------------
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _primary,
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),

      // -----------------------------------------------------------------------
      // Floating Action Button
      // -----------------------------------------------------------------------
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        elevation: 3,
        shape: CircleBorder(),
      ),

      // -----------------------------------------------------------------------
      // Input Fields
      // -----------------------------------------------------------------------
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,

        hintStyle: TextStyle(color: textMuted, fontSize: 14),

        labelStyle: TextStyle(color: textSecondary, fontSize: 13),

        floatingLabelStyle: const TextStyle(
          color: _primary,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),

        prefixIconColor: _primary,
        suffixIconColor: textSecondary,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: border),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _primary, width: 1.5),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _expense, width: 1.2),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _expense, width: 1.5),
        ),
      ),

      // -----------------------------------------------------------------------
      // Cards
      // -----------------------------------------------------------------------
      cardTheme: CardThemeData(
        color: surfaceRaised,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: border, width: 0.5),
        ),
      ),

      // -----------------------------------------------------------------------
      // Bottom Sheet
      // -----------------------------------------------------------------------
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        modalBackgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        dragHandleColor: border,
        showDragHandle: true,
      ),

      // -----------------------------------------------------------------------
      // Dialog
      // -----------------------------------------------------------------------
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceRaised,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titleTextStyle: textTheme.titleMedium,
        contentTextStyle: textTheme.bodyMedium,
      ),

      // -----------------------------------------------------------------------
      // Chips
      // -----------------------------------------------------------------------
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: isDark ? const Color(0xFF321B55) : _primaryTint,
        disabledColor: border,
        labelStyle: TextStyle(
          color: textPrimary,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),

      // -----------------------------------------------------------------------
      // Checkbox
      // -----------------------------------------------------------------------
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return _primary;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(Colors.white),
        side: BorderSide(color: border, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),

      // -----------------------------------------------------------------------
      // Radio
      // -----------------------------------------------------------------------
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return _primary;
          }
          return textMuted;
        }),
      ),

      // -----------------------------------------------------------------------
      // Switch
      // -----------------------------------------------------------------------
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }

          return isDark ? textMuted : Colors.white;
        }),
        trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return _primary;
          }

          return border;
        }),
      ),

      // -----------------------------------------------------------------------
      // Slider
      // -----------------------------------------------------------------------
      sliderTheme: const SliderThemeData(
        activeTrackColor: _primary,
        thumbColor: _primary,
        valueIndicatorColor: _primary,
      ),

      // -----------------------------------------------------------------------
      // Progress
      // -----------------------------------------------------------------------
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: _primary,
        linearTrackColor: border,
        circularTrackColor: border,
      ),

      // -----------------------------------------------------------------------
      // Tabs
      // -----------------------------------------------------------------------
      tabBarTheme: const TabBarThemeData(
        labelColor: _primary,
        unselectedLabelColor: Colors.grey,
        indicatorColor: _primary,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),

      // -----------------------------------------------------------------------
      // Navigation Bar
      // -----------------------------------------------------------------------
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        elevation: 0,

        indicatorColor: isDark ? const Color(0xFF321B55) : _primaryTint,

        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          final bool selected = states.contains(WidgetState.selected);

          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? _primary : textMuted,
          );
        }),

        iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
          final bool selected = states.contains(WidgetState.selected);

          return IconThemeData(color: selected ? _primary : textMuted);
        }),
      ),

      // -----------------------------------------------------------------------
      // Bottom Navigation Bar
      // -----------------------------------------------------------------------
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: _primary,
        unselectedItemColor: textMuted,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        elevation: 0,
      ),

      // -----------------------------------------------------------------------
      // SnackBar
      // -----------------------------------------------------------------------
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? Colors.white : textPrimary,
        contentTextStyle: TextStyle(
          color: isDark ? textPrimary : Colors.white,
          fontSize: 14,
        ),
        actionTextColor: _primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),

      // -----------------------------------------------------------------------
      // Tooltip
      // -----------------------------------------------------------------------
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isDark ? Colors.white : textPrimary,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: TextStyle(
          color: isDark ? textPrimary : Colors.white,
          fontSize: 12,
        ),
      ),

      // -----------------------------------------------------------------------
      // Icons
      // -----------------------------------------------------------------------
      iconTheme: IconThemeData(color: textPrimary, size: 20),

      // -----------------------------------------------------------------------
      // List Tiles
      // -----------------------------------------------------------------------
      listTileTheme: ListTileThemeData(
        iconColor: _primary,
        textColor: textPrimary,
        tileColor: Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Expense tracker semantic colors
  // ---------------------------------------------------------------------------

  static Color income(BuildContext context) {
    return _income;
  }

  static Color expense(BuildContext context) {
    return _expense;
  }

  static Color warning(BuildContext context) {
    return _warning;
  }

  static Color primaryTint(BuildContext context) {
    return _primaryTint;
  }
}
