import 'package:material_ui/material_ui.dart';

abstract final class DecorAIColors {
  static const brown = Color(0xFF80552F);
  static const darkBrown = Color(0xFF593B25);
  static const beige = Color(0xFFF2E8DC);
  static const background = Color(0xFFFAF8F5);
  static const surface = Colors.white;
  static const text = Color(0xFF302820);
  static const mutedText = Color(0xFF81796F);
  static const border = Color(0xFFE9E2D9);
  static const terracotta = Color(0xFFC17A5A);
  static const paleGreen = Color(0xFFE8ECE4);
}

abstract final class DecorAITextStyles {
  static const heading = TextStyle(
    color: DecorAIColors.text,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.18,
    letterSpacing: -0.5,
  );
  static const title = TextStyle(
    color: DecorAIColors.text,
    fontSize: 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );
  static const body = TextStyle(
    color: DecorAIColors.mutedText,
    fontSize: 14,
    height: 1.45,
  );
  static const label = TextStyle(
    color: DecorAIColors.mutedText,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
  static const price = TextStyle(
    color: DecorAIColors.darkBrown,
    fontSize: 15,
    fontWeight: FontWeight.w700,
  );
  static const eyebrow = TextStyle(
    color: DecorAIColors.mutedText,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
  );
}

abstract final class DecorAITheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: DecorAIColors.brown,
      primary: DecorAIColors.brown,
      secondary: DecorAIColors.beige,
      surface: DecorAIColors.surface,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      colorScheme: scheme,
      scaffoldBackgroundColor: DecorAIColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: DecorAIColors.background,
        foregroundColor: DecorAIColors.text,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: DecorAITextStyles.title,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: DecorAIColors.surface,
        indicatorColor: DecorAIColors.paleGreen,
        height: 72,
        elevation: 8,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? DecorAIColors.darkBrown : DecorAIColors.mutedText,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? DecorAIColors.darkBrown : DecorAIColors.mutedText,
          );
        }),
      ),
      cardTheme: CardThemeData(
        color: DecorAIColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DecorAIColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        hintStyle: DecorAITextStyles.body,
        prefixIconColor: DecorAIColors.mutedText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: DecorAIColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: DecorAIColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: DecorAIColors.brown, width: 1.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DecorAIColors.brown,
          foregroundColor: Colors.white,
          minimumSize: const Size(48, 50),
          elevation: 0,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: DecorAIColors.brown),
      ),
      dividerTheme: const DividerThemeData(
        color: DecorAIColors.border,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
