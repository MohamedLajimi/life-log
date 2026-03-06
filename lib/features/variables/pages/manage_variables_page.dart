import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/app_dialog.dart';
import 'package:life_log/core/widgets/custom_icon_button.dart';
import 'package:life_log/core/widgets/custom_info_display.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/features/variables/cubit/variables_cubit.dart';
import 'package:life_log/features/variables/cubit/variables_state.dart';
import 'package:life_log/features/variables/widgets/variable_list_tile.dart';
import 'package:life_log/features/variables/widgets/variables_filter_bar.dart';
import 'package:life_log/features/variables/widgets/variables_search_bar.dart';

class ManageVariablesPage extends StatelessWidget {
  const ManageVariablesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<VariablesCubit>()..load(),
      child: const _ManageVariablesView(),
    );
  }
}

class _ManageVariablesView extends StatelessWidget {
  const _ManageVariablesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('settings.manage_variables'.tr()),
        actions: [
          CustomIconButton(
            icon: Icons.add,
            onPressed: () => context.push('/settings/variables/form'),
          ),
        ],
      ),
      body: BlocConsumer<VariablesCubit, VariablesState>(
        listenWhen: (p, c) => p.actionStatus != c.actionStatus,
        listener: (context, state) {
          if (state.actionStatus == VariablesActionStatus.error &&
              state.actionError != null) {
            AppSnackbar.show(
              context,
              message: state.actionError!.tr(),
              type: SnackBarType.error,
            );
          }
        },
        buildWhen: (p, c) =>
            p.listStatus != c.listStatus ||
            p.allVariables != c.allVariables ||
            p.searchQuery != c.searchQuery ||
            p.typeFilter != c.typeFilter ||
            p.filterMode != c.filterMode,
        builder: (context, state) {
          return Column(
            children: [
              const VariablesSearchBar(),
              const VariablesFilterBar(),
              const SizedBox(height: AppDimens.sm),
              _buildContent(state, context),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent(VariablesState state, BuildContext context) {
    if (state.allVariables.isNotEmpty) {
      return _buildLoadedContent(state, context);
    }

    return switch (state.listStatus) {
      VariablesListStatus.loading || VariablesListStatus.initial =>
        const Center(child: CircularProgressIndicator.adaptive()),
      VariablesListStatus.loaded => _buildLoadedContent(state, context),
      VariablesListStatus.error =>
        state.listError != null
            ? Center(
                child: CustomInfoDisplay(
                  icon: CupertinoIcons.exclamationmark_triangle,
                  title: 'errors.title'.tr(),
                  message: state.listError!.tr(),
                  buttonText: 'retry'.tr(),
                  onButtonPressed: () => context.read<VariablesCubit>().load(),
                ),
              )
            : const SizedBox.shrink(),
    };
  }

  Widget _buildLoadedContent(VariablesState state, BuildContext context) {
    final variables = state.filteredVariables;
    final cubit = context.read<VariablesCubit>();

    return variables.isEmpty
        ? Center(
            child: CustomInfoDisplay(
              icon: CupertinoIcons.folder,
              title: 'variables.no_variables_found'.tr(),
              message: 'variables.no_variables_message'.tr(),
            ),
          )
        : Expanded(
            child: ReorderableListView.builder(
              padding: AppDimens.pagePadding.copyWith(bottom: AppDimens.huge),
              buildDefaultDragHandles: state.canReorder,
              proxyDecorator: (child, index, animation) {
                return AnimatedBuilder(
                  animation: animation,
                  builder: (context, child) {
                    return Material(
                      color: Colors.transparent,
                      elevation: animation.value * 4,
                      shadowColor: context.colorScheme.primary.withValues(
                        alpha: 0.3,
                      ),
                      borderRadius: .circular(AppDimens.radiusMd),
                      child: child,
                    );
                  },
                  child: child,
                );
              },
              onReorder: (oldIndex, newIndex) {
                if (!state.canReorder) return;
                if (newIndex > oldIndex) newIndex--;
                final ids = state.allVariables.map((v) => v.id).toList();
                final movedId = ids.removeAt(oldIndex);
                ids.insert(newIndex, movedId);
                cubit.reorderVariables(ids);
              },
              itemCount: variables.length,
              itemBuilder: (context, index) {
                final variable = variables[index];
                return VariableListTile(
                      key: ValueKey(variable.id),
                      variable: variable,
                      showDragHandle: state.canReorder,
                      onToggleActive: () =>
                          cubit.toggleVariableActive(variable.id),
                      onTap: () => context.push(
                        '/settings/variables/form',
                        extra: variable,
                      ),
                      onDelete: variable.isDefault
                          ? null
                          : () => _confirmDelete(
                              context,
                              cubit,
                              variable.id,
                              variable.displayName,
                            ),
                    )
                    .animate(
                      key: ValueKey('anim_${variable.id}'),
                      delay: (index * 40).ms,
                    )
                    .fadeIn(duration: 250.ms);
              },
            ),
          );
  }

  void _confirmDelete(
    BuildContext context,
    VariablesCubit cubit,
    String id,
    String name,
  ) {
    showAppDialog(
      context: context,
      isDestructive: true,
      title: 'delete'.tr(),
      message: 'variables.delete_confirm'.tr(),
      cancelLabel: 'cancel'.tr(),
      confirmLabel: 'confirm'.tr(),
      onConfirm: () => cubit.deleteVariable(id),
    );
  }
}
