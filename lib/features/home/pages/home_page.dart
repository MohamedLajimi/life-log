import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:life_log/features/home/cubit/home_cubit.dart';
import 'package:life_log/features/home/cubit/home_state.dart';
import 'package:life_log/features/home/widgets/insights_preview_card.dart';
import 'package:life_log/features/home/widgets/recent_activity_card.dart';
import 'package:life_log/features/home/widgets/streak_card.dart';
import 'package:life_log/features/home/widgets/today_status_card.dart';
import 'package:life_log/features/home/widgets/variable_highlights_card.dart';
import 'package:life_log/features/home/widgets/weekly_snapshot_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(
        entryRepository: getIt<DailyEntryRepository>(),
        variableRepository: getIt<VariableRepository>(),
      )..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_greetingKey.tr())),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.status == HomeStatus.loading &&
              state.activeVariables.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: context.read<HomeCubit>().refresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimens.xl),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate(
                      _buildContent(context, state),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String get _greetingKey {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'home.greeting_morning';
    if (hour < 18) return 'home.greeting_afternoon';
    return 'home.greeting_evening';
  }

  List<Widget> _buildContent(BuildContext context, HomeState state) {
    return [
      const SizedBox(height: AppDimens.md),
      TodayStatusCard(
        state: state,
        onLogNow: () => context.push('/log'),
      ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),
      const SizedBox(height: AppDimens.lg),

      StreakCard(
        streak: state.streak,
        onTap: () => context.push('/streak', extra: state.streak),
      ).animate().fadeIn(duration: 400.ms, delay: 80.ms),
      const SizedBox(height: AppDimens.lg),

      InsightsPreviewCard(
        weeklyCompletion: state.weeklyCompletion,
        completionPoints: state.weeklyCompletionPoints,
        onTap: () => context.go('/insights'),
      ).animate().fadeIn(duration: 400.ms, delay: 160.ms),
      const SizedBox(height: AppDimens.lg),

      WeeklySnapshotCard(
        weekEntries: state.weekEntries,
        totalVariables: state.totalCount,
      ).animate().fadeIn(duration: 400.ms, delay: 240.ms),
      const SizedBox(height: AppDimens.lg),

      VariableHighlightsCard(
        bestVariable: state.bestVariable,
        needsAttentionVariable: state.needsAttentionVariable,
      ).animate().fadeIn(duration: 400.ms, delay: 320.ms),
      const SizedBox(height: AppDimens.lg),

      RecentActivityCard(
        recentEntries: state.recentEntries,
        totalVariables: state.totalCount,
        onEntryTap: (entry) {
          final dateStr =
              '${entry.date.year}-${entry.date.month.toString().padLeft(2, '0')}-${entry.date.day.toString().padLeft(2, '0')}';
          context.push('/log/$dateStr');
        },
      ).animate().fadeIn(duration: 400.ms, delay: 400.ms),
      const SizedBox(height: AppDimens.xxl),

      if (state.streak.currentStreak > 0)
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primaryMuted,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Text(
              _motivationalText(state.streak.currentStreak),
              style: context.textTheme.bodySmall?.copyWith(
                color: AppColors.primaryLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ).animate().fadeIn(duration: 400.ms, delay: 480.ms),
      SizedBox(height: context.bottomPadding + AppDimens.huge),
    ];
  }

  String _motivationalText(int streakDays) {
    if (streakDays >= 30) return 'home.motivational_30'.tr();
    if (streakDays >= 14) return 'home.motivational_14'.tr();
    if (streakDays >= 7) return 'home.motivational_7'.tr();
    if (streakDays >= 3) return 'home.motivational_3'.tr();
    return 'home.motivational_1'.tr();
  }
}
