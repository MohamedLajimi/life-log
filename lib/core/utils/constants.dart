import 'package:flutter/cupertino.dart';
import 'package:life_log/core/theme/app_colors.dart';

abstract final class AppConstants {
  static const String appName = 'LifeLog';

  static const int minOnboardingVariables = 3;

  static const List<int> streakMilestones = [7, 14, 30, 60, 90, 180, 365];

  static const int defaultGraceSeconds = 30;

  static const String dateFormatDb = 'yyyy-MM-dd';
  static const String dateFormatDisplay = 'EEEE, MMM d';
  static const String dateFormatShort = 'MMM d';
  static const String dateFormatMonth = 'MMMM yyyy';

  static const List<Color> colorOptions = [
    AppColors.primary,
    Color(0xFF818CF8),
    AppColors.success,
    Color(0xFFA3E635),
    AppColors.error,
    Color(0xFFF472B6),
    Color(0xFFE879F9),
    AppColors.warning,
    Color(0xFFFB923C),
    AppColors.info,
    Color(0xFF94A3B8),
    Color(0xFFF8FAFC),
  ];

  static const navBarIcons = [
    (CupertinoIcons.house, CupertinoIcons.house_fill, 'nav.home'),
    (CupertinoIcons.calendar, CupertinoIcons.calendar_today, 'nav.calendar'),
    (CupertinoIcons.chart_bar, CupertinoIcons.chart_bar_fill, 'nav.insights'),
    (CupertinoIcons.gear, CupertinoIcons.gear_alt_fill, 'nav.settings'),
  ];
}
