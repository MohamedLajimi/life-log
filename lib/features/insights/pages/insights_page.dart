import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/custom_info_display.dart';
import 'package:life_log/domain/engine/insights_engine.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:life_log/features/insights/cubit/insights_cubit.dart';
import 'package:life_log/features/insights/cubit/insights_state.dart';
import 'package:life_log/features/insights/widgets/compare_variables_sheet.dart';
import 'package:life_log/features/insights/widgets/insights_empty_state.dart';
import 'package:life_log/features/insights/widgets/insights_overview_card.dart';
import 'package:life_log/features/insights/widgets/period_selector.dart';
import 'package:life_log/features/insights/widgets/variable_detail_sheet.dart';
import 'package:life_log/features/insights/widgets/variable_filter_bar.dart';
import 'package:life_log/features/insights/widgets/variable_summary_card.dart';

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => InsightsCubit(
        entryRepository: getIt<DailyEntryRepository>(),
        variableRepository: getIt<VariableRepository>(),
        engine: getIt<InsightsEngine>(),
      )..load(),
      child: const _InsightsView(),
    );
  }
}

class _InsightsView extends StatelessWidget {
  const _InsightsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('insights.title'.tr())),
      body: BlocBuilder<InsightsCubit, InsightsState>(
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: context.read<InsightsCubit>().refresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                if (state.isLoading && !state.hasData)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.status == InsightsStatus.error)
                  _buildError(context, state)
                else if (!state.hasData)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: InsightsEmptyState(),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.xl,
                    ),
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

  SliverFillRemaining _buildError(BuildContext context, InsightsState state) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: CustomInfoDisplay(
          icon: CupertinoIcons.exclamationmark_triangle,
          title: 'errors.title'.tr(),
          message: state.error!.tr(),
          buttonText: 'retry'.tr(),
          onButtonPressed: () => context.read<InsightsCubit>().load(),
        ),
      ),
    );
  }

  List<Widget> _buildContent(BuildContext context, InsightsState state) {
    final cubit = context.read<InsightsCubit>();

    return [
      const SizedBox(height: AppDimens.sm),

      PeriodSelector(
        selected: state.period,
        onChanged: cubit.setPeriod,
        onCustomTap: () => _showDateRangePicker(context),
        customStart: state.customStart,
        customEnd: state.customEnd,
      ).animate().fadeIn(duration: 300.ms).slideY(begin: -0.1, end: 0),
      const SizedBox(height: AppDimens.md),

      if (state.allVariables.length > 1)
        VariableFilterBar(
          variables: state.allVariables,
          selectedId: state.selectedVariableId,
          onSelected: cubit.setVariable,
        ).animate().fadeIn(duration: 300.ms, delay: 50.ms),
      const SizedBox(height: AppDimens.lg),

      if (state.isFiltered && state.selectedSummary != null)
        ..._buildSingleVariable(context, state)
      else
        ..._buildDashboard(context, state),

      SizedBox(height: context.bottomPadding + AppDimens.huge),
    ];
  }

  List<Widget> _buildDashboard(BuildContext context, InsightsState state) {
    return [
      InsightsOverviewCard(
        completionHistory: state.completionHistory,
        averageCompletion: state.averageCompletion,
        totalLogs: state.totalLogs,
        periodDays: state.effectiveDays,
      ).animate().fadeIn(duration: 400.ms, delay: 100.ms),
      const SizedBox(height: AppDimens.xxl),

      _SectionHeader(title: 'insights.variables_title'.tr()),
      const SizedBox(height: AppDimens.md),

      if (state.summaries.length >= 2)
        Align(
          alignment: .centerRight,
          child: TextButton.icon(
            onPressed: () =>
                CompareVariablesSheet.show(context, state.summaries),
            icon: const Icon(Icons.compare_arrows_rounded, size: 18),
            label: Text(
              'insights.compare_title'.tr(),
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: .w600,
              ),
            ),
          ),
        ),
      ...state.summaries.asMap().entries.map((entry) {
        final index = entry.key;
        final summary = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimens.sm),
          child:
              VariableSummaryCard(
                summary: summary,
                onTap: () => VariableDetailSheet.show(context, summary),
              ).animate().fadeIn(
                duration: 300.ms,
                delay: Duration(milliseconds: 200 + (index * 60)),
              ),
        );
      }),
    ];
  }

  List<Widget> _buildSingleVariable(BuildContext context, InsightsState state) {
    final summary = state.selectedSummary!;
    return [
      VariableSummaryCard(
        summary: summary,
        expanded: true,
        onTap: () => VariableDetailSheet.show(context, summary),
      ).animate().fadeIn(duration: 300.ms),
    ];
  }

  Future<void> _showDateRangePicker(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now,
      initialDateRange: DateTimeRange(
        start: now.subtract(const Duration(days: 30)),
        end: now,
      ),
      builder: (context, child) {
        return Theme(
          data: context.theme.copyWith(
            colorScheme: context.colorScheme.copyWith(
              primary: context.colorScheme.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && context.mounted) {
      context.read<InsightsCubit>().setCustomRange(picked.start, picked.end);
    }
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      style: context.textTheme.labelMedium?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
        letterSpacing: 1.2,
        fontWeight: .w600,
      ),
    );
  }
}
