import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/core/widgets/custom_info_display.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/repositories/daily_entry_repository.dart';
import 'package:life_log/domain/models/daily_entry.dart';
import 'package:life_log/core/widgets/variable_icon.dart';
import 'package:life_log/core/widgets/app_dialog.dart';
import 'package:life_log/core/widgets/custom_icon_button.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';

class EntryDetailPage extends StatelessWidget {
  final DateTime date;
  final DailyEntry entry;

  const EntryDetailPage({super.key, required this.date, required this.entry});

  String _formatValue(dynamic val, VariableType type) {
    if (val == null) return '-';
    switch (type) {
      case VariableType.scale5:
      case VariableType.scale10:
        return '$val / ${type == VariableType.scale5 ? 5 : 10}';
      case VariableType.boolean_:
        return val == true ? 'log.boolean_yes'.tr() : 'log.boolean_no'.tr();
      case VariableType.duration:
        return _formatDuration(val as int);
      case VariableType.number:
      case VariableType.note:
        return val.toString();
    }
  }

  String _formatDuration(int totalMinutes) {
    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes % 60;
    if (hours > 0 && mins > 0) return '${hours}h ${mins}m';
    if (hours > 0) return '${hours}h';
    return '${mins}m';
  }

  void _showDeleteDialog(BuildContext context) {
    showAppDialog(
      context: context,
      title: 'calendar.delete_entry_title'.tr(),
      message: 'calendar.delete_entry_message'.tr(),
      cancelLabel: 'cancel'.tr(),
      confirmLabel: 'delete'.tr(),
      isDestructive: true,
      onConfirm: () => _handleDelete(context),
    );
  }

  void _handleDelete(BuildContext context) async {
    final result = await getIt<DailyEntryRepository>().delete(entry.id);
    result.fold(
      (f) => AppSnackbar.show(
        context,
        message: f.message.tr(),
        type: SnackBarType.error,
      ),
      (r) {
        AppSnackbar.show(
          context,
          message: 'calendar.entry_deleted'.tr(),
          type: SnackBarType.success,
        );
        if (context.mounted) {
          context.pop();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          DateFormat.yMMMMEEEEd(context.locale.languageCode).format(date),
        ),
        actions: [
          CustomIconButton(
            icon: CupertinoIcons.trash,
            onPressed: () => _showDeleteDialog(context),
          ),
        ],
      ),
      body: FutureBuilder(
        future: getIt<VariableRepository>().getAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }

          final result = snapshot.data;

          if (snapshot.hasError || result == null) {
            return _buildErrorWidget();
          }

          return result.fold((_) => _buildErrorWidget(), (allVariables) {
            final loggedVars = allVariables
                .where(
                  (v) =>
                      entry.values.containsKey(v.id) &&
                      entry.values[v.id] != null,
                )
                .toList();

            if (loggedVars.isEmpty) {
              return Center(
                child: CustomInfoDisplay(
                  icon: CupertinoIcons.folder,
                  title: 'calendar.empty_entry_title'.tr(),
                  message: 'calendar.empty_entry_message'.tr(),
                ),
              );
            }

            final items = <Widget>[];

            if (entry.notes != null && entry.notes!.isNotEmpty) {
              items.add(_buildSectionHeader(context, 'log.notes_label'.tr()));
              items.add(
                Card(
                  child: Padding(
                    padding: AppDimens.cardPadding,
                    child: Text(
                      entry.notes!,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              );
            }

            if (loggedVars.isNotEmpty) {
              if (items.isNotEmpty) {
                items.add(const SizedBox(height: AppDimens.lg));
              }
              items.add(_buildSectionHeader(context, 'home.today_status'.tr()));
              for (final v in loggedVars) {
                final val = entry.values[v.id];
                items.add(
                  ListTile(
                    contentPadding: const .symmetric(
                      horizontal: AppDimens.md,
                      vertical: AppDimens.xs,
                    ),
                    leading: VariableIcon(
                      iconStr: v.icon,
                      color: Color(v.color),
                    ),
                    title: Text(
                      v.displayName,
                      style: context.textTheme.bodyMedium?.copyWith(),
                    ),
                    trailing: Text(
                      _formatValue(val, v.type),
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.primary,
                      ),
                    ),
                  ),
                );
              }
            }

            return ListView.separated(
              separatorBuilder: (context, index) =>
                  const SizedBox(height: AppDimens.sm),
              padding: AppDimens.pagePadding.copyWith(bottom: AppDimens.huge),
              itemCount: items.length,
              itemBuilder: (context, index) => items[index],
            );
          });
        },
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: CustomInfoDisplay(
        icon: CupertinoIcons.exclamationmark_triangle,
        title: 'errors.title'.tr(),
        message: 'errors.load_variable_error'.tr(),
        buttonText: 'retry'.tr(),
        onButtonPressed: () => getIt<VariableRepository>().getAll(),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const .only(bottom: AppDimens.sm, top: AppDimens.md),
      child: Text(
        title.toUpperCase(),
        style: context.textTheme.labelMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
          letterSpacing: 1.2,
          fontWeight: .w700,
        ),
      ),
    );
  }
}
