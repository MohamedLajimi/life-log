import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/app_dialog.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/core/widgets/custom_info_display.dart';
import 'package:life_log/core/widgets/gradient_button.dart';
import 'package:life_log/features/export/cubit/export_cubit.dart';
import 'package:life_log/features/export/cubit/export_state.dart';
import 'package:life_log/features/export/widgets/export_file_card.dart';
import 'package:life_log/features/export/widgets/export_info_card.dart';

class ExportPage extends StatelessWidget {
  const ExportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExportCubit>()..loadFiles(),
      child: const _ExportView(),
    );
  }
}

class _ExportView extends StatelessWidget {
  const _ExportView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('export.title'.tr())),
      body: BlocConsumer<ExportCubit, ExportState>(
        listenWhen: (prev, curr) => prev.errorMessage != curr.errorMessage,
        listener: (context, state) {
          if (state.errorMessage != null) {
            AppSnackbar.show(
              context,
              message: state.errorMessage!.tr(),
              type: SnackBarType.error,
            );
          }
        },
        builder: (context, state) {
          if (state.status == ExportStatus.loading) {
            return const Center(child: CircularProgressIndicator.adaptive());
          }

          if (state.status == ExportStatus.error && state.files.isEmpty) {
            return CustomInfoDisplay(
              icon: CupertinoIcons.exclamationmark_triangle,
              title: 'export.load_error_title'.tr(),
              message: 'export.load_error_message'.tr(),
              buttonText: 'export.retry'.tr(),
              onButtonPressed: () => context.read<ExportCubit>().loadFiles(),
            );
          }

          return Padding(
            padding: AppDimens.pageWithTop,
            child: Column(
              children: [
                ExportInfoCard(
                  lastExportDate: state.lastExportDate,
                  canExport: state.canExport,
                  daysUntilNextExport: state.daysUntilNextExport,
                ),
                if (state.canExport) ...[
                  const SizedBox(height: AppDimens.lg),
                  GradientButton(
                    text: 'export.export_btn'.tr(),
                    isLoading: state.status == ExportStatus.exporting,
                    onPressed:
                        state.canExport &&
                            state.status != ExportStatus.exporting
                        ? () => _onExport(context)
                        : null,
                  ),
                ],
                const SizedBox(height: AppDimens.xxl),

                Row(
                  children: [
                    Icon(
                      CupertinoIcons.doc_text,
                      size: 16,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppDimens.sm),
                    Text(
                      'export.history'.tr(),
                      style: context.textTheme.labelLarge?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${state.files.length}/${ExportCubit.maxRetainedFiles}',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const Divider(height: AppDimens.xxl),

                Expanded(
                  child: state.files.isEmpty
                      ? Padding(
                          padding: const .symmetric(horizontal: AppDimens.lg),
                          child: CustomInfoDisplay(
                            icon: CupertinoIcons.doc,
                            title: 'export.no_exports_title'.tr(),
                            message: 'export.no_exports_message'.tr(),
                          ),
                        )
                      : ListView.separated(
                          itemCount: state.files.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: AppDimens.sm),
                          itemBuilder: (context, index) {
                            final file = state.files[index];
                            return ExportFileCard(
                              file: file,
                              onShare: () => context
                                  .read<ExportCubit>()
                                  .shareFile(file.path),
                              onDelete: () =>
                                  _showDeleteDialog(context, file.path),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _onExport(BuildContext context) async {
    final cubit = context.read<ExportCubit>();
    final success = await cubit.export();
    if (!context.mounted) return;

    if (success) {
      AppSnackbar.show(
        context,
        message: 'export.export_success'.tr(),
        type: SnackBarType.success,
      );
    }
  }

  void _showDeleteDialog(BuildContext context, String path) {
    showAppDialog(
      context: context,
      isDestructive: true,
      title: 'export.delete_dialog_title'.tr(),
      message: 'export.delete_dialog_message'.tr(),
      cancelLabel: 'cancel'.tr(),
      confirmLabel: 'delete'.tr(),
      onConfirm: () => _onDelete(context, path),
    );
  }

  void _onDelete(BuildContext context, String path) async {
    final cubit = context.read<ExportCubit>();
    final filesBefore = cubit.state.files.length;
    await cubit.deleteFile(path);
    if (!context.mounted) return;

    final filesAfter = cubit.state.files.length;
    if (filesAfter < filesBefore) {
      AppSnackbar.show(
        context,
        message: 'export.deleted'.tr(),
        type: SnackBarType.success,
      );
    }
  }
}
