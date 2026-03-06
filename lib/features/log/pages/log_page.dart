import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/app_dialog.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/core/widgets/custom_info_display.dart';
import 'package:life_log/core/widgets/gradient_button.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:life_log/features/log/cubit/log_cubit.dart';
import 'package:life_log/features/log/cubit/log_state.dart';
import 'package:life_log/features/log/widgets/notes_input.dart';
import 'package:life_log/features/log/widgets/variable_input_display.dart';

class LogPage extends StatelessWidget {
  final DateTime date;

  const LogPage({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LogCubit(
        entryRepository: getIt<DailyEntryRepository>(),
        variableRepository: getIt<VariableRepository>(),
        date: date,
      )..load(),
      child: const _LogView(),
    );
  }
}

class _LogView extends StatelessWidget {
  const _LogView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LogCubit, LogState>(
      listenWhen: (prev, curr) =>
          prev.status == LogStatus.saving &&
          (curr.status == LogStatus.saved || curr.status == LogStatus.error),
      listener: (context, state) {
        if (state.status == LogStatus.saved) {
          AppSnackbar.show(
            context,
            message: 'log.entry_saved'.tr(),
            type: SnackBarType.success,
          );
          context.pop();
        } else if (state.status == LogStatus.error &&
            state.errorMessage != null) {
          AppSnackbar.show(
            context,
            message: state.errorMessage!.tr(),
            type: SnackBarType.error,
          );
        }
      },
      buildWhen: (p, c) =>
          c.status == LogStatus.loading ||
          c.status == LogStatus.loaded ||
          (p.status == LogStatus.loading && c.status == LogStatus.error),
      builder: (context, state) {
        final cubit = context.read<LogCubit>();

        return PopScope(
          canPop: !state.isDirty,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              _showDiscardDialog(context);
            }
          },
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () =>
                    state.isDirty ? _showDiscardDialog(context) : context.pop(),
              ),
              title: Text(
                state.isToday
                    ? 'log.todays_log'.tr()
                    : 'log.edit_log'.tr(
                        namedArgs: {
                          'date': DateFormat.MMMd().format(state.date),
                        },
                      ),
              ),
              actions: [
                if (state.activeVariables.isNotEmpty)
                  Padding(
                    padding: const .only(right: AppDimens.md),
                    child: Center(
                      child: Container(
                        padding: const .symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _statusColor(
                            context,
                            state,
                          ).withValues(alpha: 0.15),
                          borderRadius: .circular(20),
                        ),
                        child: Text(
                          '${state.loggedCount}/${state.activeVariables.length}',
                          style: context.textTheme.labelMedium?.copyWith(
                            color: _statusColor(context, state),
                            fontWeight: .w700,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            body: state.status == LogStatus.loading
                ? const Center(child: CircularProgressIndicator())
                : state.status == LogStatus.error && state.errorMessage != null
                ? CustomInfoDisplay(
                    icon: CupertinoIcons.exclamationmark_triangle,
                    title: 'errors.title'.tr(),
                    message: state.errorMessage!.tr(),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: ListView.separated(
                          padding: const .fromLTRB(
                            AppDimens.xl,
                            AppDimens.md,
                            AppDimens.xl,
                            AppDimens.lg,
                          ),
                          itemCount: state.activeVariables.length + 1,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppDimens.md),
                          itemBuilder: (context, index) {
                            if (index == state.activeVariables.length) {
                              return NotesInput(
                                initialValue: state.notes,
                                onChanged: cubit.updateNotes,
                              );
                            }

                            final variable = state.activeVariables[index];
                            return VariableInputDisplay(
                              variable: variable,
                              currentValue: state.getValue(variable.id),
                            );
                          },
                        ),
                      ),

                      Container(
                        padding: const .fromLTRB(
                          AppDimens.xl,
                          AppDimens.md,
                          AppDimens.xl,
                          AppDimens.xxl,
                        ),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(color: context.colorScheme.outline),
                          ),
                        ),
                        child: GradientButton(
                          text: 'log.save_log'.tr(),
                          isLoading: state.status == LogStatus.saving,
                          onPressed: state.isDirty ? cubit.save : null,
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Color _statusColor(BuildContext context, LogState state) {
    final pct = state.completionPercent;
    if (pct >= 1.0) return context.colorScheme.primary;
    if (pct > 0) return context.colorScheme.secondary;
    return context.colorScheme.onSurfaceVariant;
  }

  void _showDiscardDialog(BuildContext context) {
    showAppDialog(
      context: context,
      title: 'log.unsaved_title'.tr(),
      message: 'log.unsaved_message'.tr(),
      cancelLabel: 'cancel'.tr(),
      confirmLabel: 'log.discard'.tr(),
      onConfirm: () => context.pop(),
    );
  }
}
