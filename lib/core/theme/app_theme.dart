import 'package:flutter/material.dart';

const appBackground = Color(0xFF0B0D12);
const appSurface = Color(0xFF151922);
const appElevatedSurface = Color(0xFF222835);
const appAccent = Colors.blue;
const appText = Color(0xFFF5F7FA);
const appSecondaryText = Color(0xFF9CA3AF);
const appRating = Color(0xFFFBBF24);
const appError = Color(0xFFF87171);

ThemeData buildAppTheme() {
  const colors = ColorScheme.dark(
    primary: appAccent,
    onPrimary: appBackground,
    primaryContainer: appAccent,
    onPrimaryContainer: appBackground,
    secondary: appAccent,
    onSecondary: appBackground,
    secondaryContainer: appElevatedSurface,
    onSecondaryContainer: appAccent,
    surface: appSurface,
    onSurface: appText,
    onSurfaceVariant: appSecondaryText,
    surfaceContainerHigh: appElevatedSurface,
    error: appError,
    onError: appBackground,
  );
  final base = ThemeData(
    colorScheme: colors,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: appBackground,
    materialTapTargetSize: MaterialTapTargetSize.padded,
  );
  return base.copyWith(
    textTheme: base.textTheme
        .copyWith(
          headlineSmall: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
          ),
          titleLarge: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
          titleMedium: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          titleSmall: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.25,
          ),
          bodySmall: const TextStyle(
            fontSize: 12,
            height: 1.25,
            color: appSecondaryText,
          ),
        )
        .apply(fontFamily: 'Inter', bodyColor: appText, displayColor: appText),
    appBarTheme: const AppBarThemeData(
      backgroundColor: appBackground,
      foregroundColor: appText,
      titleTextStyle: TextStyle(
        fontFamily: 'Inter',
        color: appText,
        fontSize: 26,
        fontWeight: FontWeight.w700,
      ),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: appSurface,
      indicatorColor: appElevatedSurface,
      height: 72,
      iconTheme: WidgetStateProperty.fromMap({
        WidgetState.selected: IconThemeData(color: appAccent),
        WidgetState.any: IconThemeData(color: appSecondaryText),
      }),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(minimumSize: const Size.square(48)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
    ),
  );
}
