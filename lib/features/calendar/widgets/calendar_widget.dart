import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/features/calendar/cubit/calendar_cubit.dart';
import 'package:life_log/features/calendar/cubit/calendar_state.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarWidget extends StatelessWidget {
  final CalendarState state;
  const CalendarWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CalendarCubit>();

    return Padding(
      padding: AppDimens.pageWithTop,
      child: Card(
        child: Padding(
          padding: AppDimens.cardPadding,
          child: TableCalendar(
            locale: context.locale.languageCode,
            firstDay: DateTime.utc(2026, 1, 1),
            lastDay: DateTime.utc(DateTime.now().year + 5, 12, 31),
            focusedDay: state.focusedDate,
            calendarFormat: state.calendarFormat,
            availableCalendarFormats: {
              CalendarFormat.month: 'calendar.month'.tr(),
              CalendarFormat.week: 'calendar.week'.tr(),
            },
            selectedDayPredicate: (day) => isSameDay(state.selectedDate, day),
            onDaySelected: (selectedDay, focusedDay) {
              cubit.onDaySelected(selectedDay, focusedDay);
            },
            onFormatChanged: (format) {
              cubit.onFormatChanged(format);
            },
            onPageChanged: (focusedDay) {
              cubit.onPageChanged(focusedDay);
            },
            headerStyle: HeaderStyle(
              formatButtonVisible: true,
              titleCentered: true,
              formatButtonShowsNext: false,
              formatButtonDecoration: BoxDecoration(
                color: context.colorScheme.primary.withValues(alpha: 0.15),
                borderRadius: .circular(AppDimens.radiusLg),
              ),
              formatButtonTextStyle: context.textTheme.labelMedium!.copyWith(
                color: AppColors.primaryLight,
              ),
              leftChevronIcon: Icon(
                CupertinoIcons.chevron_left,
                size: 16,
                color: context.colorScheme.onSurface,
              ),
              rightChevronIcon: Icon(
                CupertinoIcons.chevron_right,
                size: 16,
                color: context.colorScheme.onSurface,
              ),
            ),
            calendarStyle: CalendarStyle(
              selectedDecoration: BoxDecoration(
                color: context.colorScheme.primary,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: context.colorScheme.primary.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              defaultTextStyle: context.textTheme.bodyMedium!,
              weekendTextStyle: context.textTheme.bodyMedium!,
              outsideTextStyle: context.textTheme.bodyMedium!.copyWith(
                color: context.colorScheme.onSurface.withValues(alpha: 0.3),
              ),
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: context.textTheme.bodyMedium!,
              weekendStyle: context.textTheme.bodyMedium!,
            ),
            calendarBuilders: CalendarBuilders(
              markerBuilder: (context, date, events) {
                final isLogged = state.loggedDates.any(
                  (loggedDate) => isSameDay(loggedDate, date),
                );

                if (isLogged) {
                  return Positioned(
                    bottom: 6,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                      ),
                    ),
                  );
                }
                return null;
              },
            ),
          ),
        ),
      ),
    );
  }
}
