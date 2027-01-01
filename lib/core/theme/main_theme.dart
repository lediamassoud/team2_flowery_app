import 'package:flowery/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({required this.success, required this.onSuccess});

  final Color success;
  final Color onSuccess;

  @override
  AppSemanticColors copyWith({Color? success, Color? onSuccess}) {
    return AppSemanticColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
    );
  }
}

abstract final class AppTypography {
  static final TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 80.sp,
      fontWeight: FontWeight.w500,
      height: 1.12,
    ),

    displayMedium: TextStyle(
      fontSize: 57.sp,
      fontWeight: FontWeight.w500,
      height: 1.12,
    ),
    displaySmall: TextStyle(
      fontSize: 36.sp,
      fontWeight: FontWeight.w500,
      height: 1.22,
    ),
    headlineLarge: TextStyle(
      fontSize: 32.sp,
      fontWeight: FontWeight.w600,
      height: 1.25,
    ),
    headlineMedium: TextStyle(
      fontSize: 28.sp,
      fontWeight: FontWeight.w600,
      height: 1.29,
    ),

    headlineSmall: TextStyle(
      fontSize: 24.sp,
      fontWeight: FontWeight.w500,
      height: 1.33,
    ),

    titleLarge: TextStyle(
      fontSize: 20.sp,
      fontWeight: FontWeight.w500,
      height: 1.4,
    ),

    titleMedium: TextStyle(
      fontSize: 18.sp,
      fontWeight: FontWeight.w500,
      height: 1.33,
    ),

    titleSmall: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      height: 1.25,
    ),

    bodyLarge: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w400,
      height: 1.5,
    ),

    bodyMedium: TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
      height: 1.43,
    ),

    bodySmall: TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      height: 1.33,
    ),

    labelLarge: TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      height: 1.43,
    ),

    labelMedium: TextStyle(
      fontSize: 13.sp,
      fontWeight: FontWeight.w400,
      height: 1.23,
    ),

    labelSmall: TextStyle(
      fontSize: 11.sp,
      fontWeight: FontWeight.w400,
      height: 1.45,
    ),
  );
}

abstract final class AppTheme {
  static const String fontFamily = 'Inter';

  static const double radiusCard = 16;
  static const double radiusField = 12;

  static const ColorScheme _scheme = ColorScheme(
    brightness: Brightness.light,

    primary: AppColors.pinkBase,
    onPrimary: AppColors.white,
    primaryContainer: AppColors.pink10,
    onPrimaryContainer: AppColors.pink90,

    secondary: AppColors.inkBase,
    onSecondary: AppColors.white,
    secondaryContainer: AppColors.neutralBase,
    onSecondaryContainer: AppColors.inkBase,
    tertiary: AppColors.pink60,
    onTertiary: AppColors.white,
    error: AppColors.error,
    onError: AppColors.white,
    surface: AppColors.white,
    onSurface: AppColors.inkBase,
    surfaceContainerLowest: AppColors.white,
    surfaceContainerLow: AppColors.neutralBase,
    surfaceContainer: AppColors.neutral50,
    surfaceContainerHigh: AppColors.neutral60,
    surfaceContainerHighest: AppColors.neutral70,
    onSurfaceVariant: AppColors.ink40,
    outline: AppColors.ink20,
    outlineVariant: AppColors.ink10,
    shadow: AppColors.black,
    scrim: AppColors.black,
    inverseSurface: AppColors.inkBase,
    onInverseSurface: AppColors.white,
    inversePrimary: AppColors.pink30,
  );

  static ThemeData light() {
    final textTheme = GoogleFonts.interTextTheme(AppTypography.textTheme)
        .apply(
          bodyColor: AppColors.inkBase,
          displayColor: AppColors.inkBase,
        );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: _scheme,
      scaffoldBackgroundColor: AppColors.white,
      textTheme: textTheme,
    );

    return base.copyWith(
      extensions: const <ThemeExtension<dynamic>>[
        AppSemanticColors(
          success: AppColors.success,
          onSuccess: AppColors.white,
        ),
      ],
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.inkBase,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.pinkBase,
          foregroundColor: AppColors.white,
          minimumSize: Size.fromHeight(52.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusField.r),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.pinkBase,
          foregroundColor: AppColors.white,
          elevation: 0,
          minimumSize: Size.fromHeight(52.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusField.r),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.pinkBase,
          side: const BorderSide(color: AppColors.pinkBase),
          minimumSize: Size.fromHeight(52.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusField.r),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.pinkBase,
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.neutralBase,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.ink30),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusField.r),
          borderSide: const BorderSide(color: AppColors.ink10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusField.r),
          borderSide: const BorderSide(color: AppColors.ink10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusField.r),
          borderSide: const BorderSide(color: AppColors.pinkBase, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusField.r),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusField.r),
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard.r),
          side: const BorderSide(color: AppColors.neutral60),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.neutral60,
        thickness: 1,
        space: 1,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.pinkBase,
        unselectedItemColor: AppColors.ink30,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: textTheme.labelSmall,
        unselectedLabelStyle: textTheme.labelSmall,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.inkBase,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.white,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusField.r),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard.r),
        ),
      ),
    );
  }
}
