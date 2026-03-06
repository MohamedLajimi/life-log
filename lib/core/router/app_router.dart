import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/domain/repositories/settings_repository.dart';
import 'package:life_log/features/calendar/pages/entry_detail_page.dart';
import 'package:life_log/features/onboarding/onboarding_screen.dart';
import 'package:life_log/features/home/pages/home_page.dart';
import 'package:life_log/features/log/pages/log_page.dart';
import 'package:life_log/features/settings/pages/settings_page.dart';
import 'package:life_log/features/variables/pages/manage_variables_page.dart';
import 'package:life_log/features/variables/pages/variable_form_page.dart';
import 'package:life_log/features/shell/main_scaffold.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/models/daily_entry.dart';
import 'package:life_log/domain/models/streak.dart';
import 'package:life_log/features/calendar/pages/calendar_page.dart';
import 'package:life_log/features/export/pages/export_page.dart';
import 'package:life_log/features/home/pages/streak_page.dart';
import 'package:life_log/features/insights/pages/insights_page.dart';
import 'package:life_log/features/settings/pages/help_support_page.dart';
import 'package:life_log/features/settings/pages/privacy_policy_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

Future<bool> _isOnboardingComplete() async {
  final repo = getIt<SettingsRepository>();
  final result = await repo.get();
  return result.fold((_) => false, (settings) => settings.isOnboardingComplete);
}

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  redirect: (context, state) async {
    final isComplete = await _isOnboardingComplete();
    final isOnboarding = state.matchedLocation.startsWith('/onboarding');

    if (!isComplete && !isOnboarding) {
      return '/onboarding';
    }

    if (isComplete && isOnboarding) {
      return '/home';
    }

    return null;
  },
  routes: [
    GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),

    StatefulShellRoute.indexedStack(
      builder: (_, _, navigationShell) =>
          MainScaffold(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/home', builder: (_, _) => const HomePage())],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/calendar',
              builder: (_, _) => const CalendarPage(),
              routes: [
                GoRoute(
                  parentNavigatorKey: _rootNavigatorKey,
                  path: 'entry/:date',
                  builder: (_, state) {
                    final date = DateTime.parse(state.pathParameters['date']!);
                    final entry = state.extra as DailyEntry;
                    return EntryDetailPage(date: date, entry: entry);
                  },
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(path: '/insights', builder: (_, _) => const InsightsPage()),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (_, _) => const SettingsPage(),
              routes: [
                GoRoute(
                  path: 'variables',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (_, _) => const ManageVariablesPage(),
                ),
                GoRoute(
                  path: 'variables/form',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (_, state) => VariableFormPage(
                    variableToEdit: state.extra as Variable?,
                  ),
                ),
                GoRoute(
                  path: 'export',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (_, _) => const ExportPage(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),

    GoRoute(
      path: '/log',
      builder: (_, _) => LogPage(date: DateTime.now()),
    ),
    GoRoute(
      path: '/log/:date',
      builder: (_, state) {
        final dateStr = state.pathParameters['date'] ?? '';
        final date = DateTime.tryParse(dateStr) ?? DateTime.now();
        return LogPage(date: date);
      },
    ),
    GoRoute(
      path: '/streak',
      pageBuilder: (_, state) {
        final streak = state.extra as Streak?;
        return MaterialPage(
          fullscreenDialog: true,
          child: StreakPage(streak: streak ?? Streak.empty),
        );
      },
    ),
    GoRoute(path: '/settings/help', builder: (_, _) => const HelpSupportPage()),
    GoRoute(
      path: '/settings/privacy',
      builder: (_, _) => const PrivacyPolicyPage(),
    ),
  ],
);
