import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'calendar_state.dart';

class CalendarCubit extends Cubit<CalendarState> {
  final DailyEntryRepository _entryRepository;
  final VariableRepository _variableRepository;
  StreamSubscription? _entrySubscription;

  CalendarCubit({
    required DailyEntryRepository entryRepository,
    required VariableRepository variableRepository,
  }) : _entryRepository = entryRepository,
       _variableRepository = variableRepository,
       super(
         CalendarState(
           focusedDate: DateTime.now(),
           selectedDate: DateTime.now(),
         ),
       );

  Future<void> init() async {
    emit(state.copyWith(pageStatus: CalendarPageStatus.loading));
    await _getActive();
    await _loadMonthData(state.focusedDate);
    await _selectDate(state.selectedDate);
  }

  Future<void> _getActive() async {
    final result = await _variableRepository.getActive();

    result.fold(
      (failure) => emit(
        state.copyWith(
          pageStatus: CalendarPageStatus.error,
          pageErrorMessage: failure.message,
        ),
      ),
      (v) => emit(
        state.copyWith(
          activeVariablesCount: v.length,
          pageStatus: CalendarPageStatus.loaded,
        ),
      ),
    );
  }

  Future<void> _loadMonthData(DateTime date) async {
    final result = await _entryRepository.getLoggedDatesInMonth(
      date.year,
      date.month,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          pageStatus: CalendarPageStatus.error,
          pageErrorMessage: failure.message,
        ),
      ),
      (dates) => emit(
        state.copyWith(
          pageStatus: CalendarPageStatus.loaded,
          loggedDates: dates,
          clearPageError: true,
        ),
      ),
    );
  }

  Future<void> _selectDate(DateTime date) async {
    _entrySubscription?.cancel();
    _entrySubscription = _entryRepository
        .watchByDate(date)
        .listen(
          (entry) {
            emit(
              state.copyWith(
                selectedDate: date,
                selectedEntry: entry,
                clearSelectedEntry: entry == null,
                pageStatus: CalendarPageStatus.loaded,
              ),
            );
            refreshCurrentMonth();
          },
          onError: (error) {
            emit(
              state.copyWith(
                actionStatus: CalendarActionStatus.error,
                actionErrorMessage: 'errors.load_entry_failed',
              ),
            );
          },
        );
  }

  void onFormatChanged(CalendarFormat format) {
    if (state.calendarFormat != format) {
      emit(state.copyWith(calendarFormat: format));
    }
  }

  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(state.selectedDate, selectedDay)) {
      emit(state.copyWith(focusedDate: focusedDay));
      _selectDate(selectedDay);
    }
  }

  void onPageChanged(DateTime focusedDay) {
    emit(state.copyWith(focusedDate: focusedDay));
    _loadMonthData(focusedDay);
  }

  void refreshCurrentMonth() {
    _loadMonthData(state.focusedDate);
  }

  @override
  Future<void> close() {
    _entrySubscription?.cancel();
    return super.close();
  }
}
