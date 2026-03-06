import 'package:equatable/equatable.dart';
import 'package:life_log/domain/models/daily_entry.dart';
import 'package:table_calendar/table_calendar.dart';

enum CalendarPageStatus { initial, loading, loaded, error }

enum CalendarActionStatus { idle, loading, error }

class CalendarState extends Equatable {
  final CalendarPageStatus pageStatus;
  final String? pageErrorMessage;

  final CalendarActionStatus actionStatus;
  final String? actionErrorMessage;

  final CalendarFormat calendarFormat;
  final DateTime focusedDate;
  final DateTime selectedDate;
  final List<DateTime> loggedDates;
  final DailyEntry? selectedEntry;

  final int? activeVariablesCount;

  const CalendarState({
    this.pageStatus = CalendarPageStatus.initial,
    this.pageErrorMessage,
    this.actionStatus = CalendarActionStatus.idle,
    this.actionErrorMessage,
    this.calendarFormat = CalendarFormat.month,
    required this.focusedDate,
    required this.selectedDate,
    this.loggedDates = const [],
    this.selectedEntry,
    this.activeVariablesCount,
  });

  CalendarState copyWith({
    CalendarPageStatus? pageStatus,
    String? pageErrorMessage,
    bool clearPageError = false,
    CalendarActionStatus? actionStatus,
    String? actionErrorMessage,
    bool clearActionError = false,
    CalendarFormat? calendarFormat,
    DateTime? focusedDate,
    DateTime? selectedDate,
    List<DateTime>? loggedDates,
    DailyEntry? selectedEntry,
    int? activeVariablesCount,
    bool clearSelectedEntry = false,
  }) {
    return CalendarState(
      pageStatus: pageStatus ?? this.pageStatus,
      pageErrorMessage: clearPageError
          ? null
          : (pageErrorMessage ?? this.pageErrorMessage),
      actionStatus: actionStatus ?? this.actionStatus,
      actionErrorMessage: clearActionError
          ? null
          : (actionErrorMessage ?? this.actionErrorMessage),
      calendarFormat: calendarFormat ?? this.calendarFormat,
      focusedDate: focusedDate ?? this.focusedDate,
      selectedDate: selectedDate ?? this.selectedDate,
      loggedDates: loggedDates ?? this.loggedDates,
      activeVariablesCount: activeVariablesCount ?? this.activeVariablesCount,
      selectedEntry: clearSelectedEntry
          ? null
          : (selectedEntry ?? this.selectedEntry),
    );
  }

  @override
  List<Object?> get props => [
    pageStatus,
    pageErrorMessage,
    actionStatus,
    actionErrorMessage,
    calendarFormat,
    focusedDate,
    selectedDate,
    loggedDates,
    selectedEntry,
    activeVariablesCount,
  ];
}
