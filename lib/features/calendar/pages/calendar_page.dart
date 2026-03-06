import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/core/widgets/custom_info_display.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:life_log/features/calendar/cubit/calendar_cubit.dart';
import 'package:life_log/features/calendar/cubit/calendar_state.dart';
import 'package:life_log/features/calendar/widgets/calendar_widget.dart';
import 'package:life_log/features/calendar/widgets/entry_summary_card.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CalendarCubit(
        entryRepository: getIt<DailyEntryRepository>(),
        variableRepository: getIt<VariableRepository>(),
      )..init(),
      child: const _CalendarView(),
    );
  }
}

class _CalendarView extends StatelessWidget {
  const _CalendarView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CalendarCubit, CalendarState>(
      listenWhen: (prev, curr) =>
          prev.actionStatus != curr.actionStatus &&
          curr.actionStatus == CalendarActionStatus.error,
      listener: (context, state) {
        if (state.actionErrorMessage != null) {
          AppSnackbar.show(
            context,
            message: state.actionErrorMessage!.tr(),
            type: SnackBarType.error,
          );
        }
      },
      buildWhen: (prev, curr) =>
          prev.pageStatus != curr.pageStatus ||
          prev.focusedDate != curr.focusedDate ||
          prev.selectedDate != curr.selectedDate ||
          prev.calendarFormat != curr.calendarFormat ||
          prev.loggedDates != curr.loggedDates ||
          prev.selectedEntry != curr.selectedEntry,
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text('calendar.title'.tr())),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, CalendarState state) {
    if (state.pageStatus == CalendarPageStatus.loading ||
        state.pageStatus == CalendarPageStatus.initial) {
      return const Center(child: CircularProgressIndicator.adaptive());
    }

    if (state.pageStatus == CalendarPageStatus.error &&
        state.pageErrorMessage != null) {
      return Center(
        child: CustomInfoDisplay(
          icon: CupertinoIcons.exclamationmark_triangle,
          title: 'errors.title'.tr(),
          message: state.pageErrorMessage!.tr(),
          buttonText: 'retry'.tr(),
          onButtonPressed: () => context.read<CalendarCubit>().init(),
        ),
      );
    }

    return ListView(
      children: [
        CalendarWidget(state: state),
        const SizedBox(height: AppDimens.xxl),
        _buildSelectedDateDetails(context, state),
      ],
    );
  }

  Widget _buildSelectedDateDetails(BuildContext context, CalendarState state) {
    if (state.selectedEntry == null) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final selected = DateTime(
        state.selectedDate.year,
        state.selectedDate.month,
        state.selectedDate.day,
      );
      final isFuture = selected.isAfter(today);

      if (isFuture) {
        return Padding(
          padding: const .symmetric(horizontal: AppDimens.xl),
          child: CustomInfoDisplay(
            icon: CupertinoIcons.time,
            title: DateFormat.yMMMMd().format(state.selectedDate),
            message: 'calendar.future_day'.tr(),
          ),
        );
      }

      return Padding(
        padding: const .symmetric(horizontal: AppDimens.xl),
        child: Column(
          spacing: AppDimens.xl,
          children: [
            CustomInfoDisplay(
              icon: CupertinoIcons.calendar_badge_minus,
              title: DateFormat.yMMMMd().format(state.selectedDate),
              message: 'calendar.no_entry'.tr(),
              buttonText: 'home.log_now'.tr(),
              onButtonPressed: () {
                final dateStr = state.selectedDate
                    .toIso8601String()
                    .split('T')
                    .first;
                context.push('/log/$dateStr').then((_) {
                  if (context.mounted) {
                    context.read<CalendarCubit>().refreshCurrentMonth();
                  }
                });
              },
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: AppDimens.pagePadding.copyWith(bottom: AppDimens.huge),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.md),
            child: Text(
              DateFormat.yMMMMd().format(state.selectedDate),
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: .w600,
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          EntrySummaryCard(state: state),
        ],
      ),
    );
  }
}
