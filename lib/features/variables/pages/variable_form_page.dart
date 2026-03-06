import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/di/injection.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/utils/constants.dart';
import 'package:life_log/core/widgets/app_snackbar.dart';
import 'package:life_log/core/widgets/custom_text_field.dart';
import 'package:life_log/core/widgets/gradient_button.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/domain/repositories/variable_repository.dart';
import 'package:life_log/features/variables/cubit/variable_form_cubit.dart';
import 'package:life_log/features/variables/cubit/variable_form_state.dart';
import 'package:life_log/features/variables/cubit/variables_cubit.dart';
import 'package:life_log/features/variables/widgets/goal_input.dart';
import 'package:life_log/features/variables/widgets/variable_color_selector.dart';
import 'package:life_log/features/variables/widgets/variable_icon_selector.dart';
import 'package:life_log/features/variables/widgets/variable_type_selector.dart';

class VariableFormPage extends StatelessWidget {
  final Variable? variableToEdit;

  const VariableFormPage({super.key, this.variableToEdit});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => VariableFormCubit(
            repository: getIt<VariableRepository>(),
            variableToEdit: variableToEdit,
          ),
        ),
        BlocProvider.value(value: getIt<VariablesCubit>()),
      ],
      child: const _VariableFormView(),
    );
  }
}

class _VariableFormView extends StatelessWidget {
  const _VariableFormView();

  @override
  Widget build(BuildContext context) {
    final formCubit = context.read<VariableFormCubit>();

    return BlocListener<VariableFormCubit, VariableFormState>(
      listenWhen: (p, c) => p.status != c.status,
      listener: (context, state) {
        if (state.status == VariableFormStatus.success) {
          context.read<VariablesCubit>().refresh();
          context.pop();
        } else if (state.status == VariableFormStatus.error &&
            state.errorMessage != null) {
          AppSnackbar.show(
            context,
            message: state.errorMessage!.tr(),
            type: SnackBarType.error,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            formCubit.isEditing
                ? 'settings.edit_variable'.tr()
                : 'variables.create_title'.tr(),
          ),
        ),
        body: const _FormBody(),
      ),
    );
  }
}

class _FormBody extends StatefulWidget {
  const _FormBody();

  @override
  State<_FormBody> createState() => _FormBodyState();
}

class _FormBodyState extends State<_FormBody> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final formCubit = context.read<VariableFormCubit>();
    final variablesCubit = context.read<VariablesCubit>();

    final maxOrder = variablesCubit.state.allVariables.isEmpty
        ? 0
        : variablesCubit.state.allVariables
              .map((e) => e.sortOrder)
              .reduce((a, b) => a > b ? a : b);

    formCubit.submit(nextSortOrder: maxOrder + 100);
  }

  @override
  Widget build(BuildContext context) {
    final formCubit = context.read<VariableFormCubit>();

    return Form(
      key: _formKey,
      autovalidateMode: .always,
      child: BlocBuilder<VariableFormCubit, VariableFormState>(
        builder: (context, state) {
          return ListView(
            padding: const .symmetric(
              horizontal: AppDimens.xl,
              vertical: AppDimens.md,
            ),
            children: [
              _FormSection(
                label: 'variables.name_label'.tr(),
                child: CustomTextField(
                  controller: formCubit.nameController,
                  hintText: 'variables.name_hint'.tr(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'variables.name_required'.tr();
                    }
                    return null;
                  },
                ),
              ),
              _FormSection(
                label: 'variables.type_label'.tr(),
                child: VariableTypeSelector(
                  selectedType: state.type,
                  isEditing: formCubit.isEditing,
                  onChanged: formCubit.setType,
                ),
              ),
              if (state.supportsGoal)
                _FormSection(
                  label: 'variables.goal_label'.tr(),
                  child: GoalInput(
                    type: state.type,
                    controller: formCubit.goalController,
                    boolGoalValue: state.boolGoal,
                    durationGoalMinutes: state.durationGoalMinutes,
                    onBoolGoalChanged: formCubit.setBoolGoal,
                    onDurationGoalChanged: formCubit.setDurationGoal,
                  ),
                ),
              _FormSection(
                label: 'variables.color_label'.tr(),
                child: VariableColorSelector(
                  selectedColor: Color(state.color),
                  colorOptions: AppConstants.colorOptions,
                  onChanged: (c) => formCubit.setColor(c.toARGB32()),
                ),
              ),
              _FormSection(
                label: 'variables.icon_label'.tr(),
                child: VariableIconSelector(
                  selectedIcon: state.icon,
                  onChanged: formCubit.setIcon,
                ),
              ),
              const SizedBox(height: AppDimens.xxl),
              BlocBuilder<VariableFormCubit, VariableFormState>(
                buildWhen: (p, c) =>
                    p.status != c.status || p.hasChanges != c.hasChanges,
                builder: (context, state) {
                  final isSaving = state.status == VariableFormStatus.saving;
                  final disableSubmit =
                      formCubit.isLocked ||
                      isSaving ||
                      (formCubit.isEditing && !state.hasChanges);
                  return GradientButton(
                    text: formCubit.isEditing
                        ? 'variables.save_changes'.tr()
                        : 'variables.create_title'.tr(),
                    isLoading: isSaving,
                    onPressed: disableSubmit ? null : _submit,
                  );
                },
              ),
              const SizedBox(height: AppDimens.huge),
            ],
          );
        },
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  final String label;
  final Widget child;

  const _FormSection({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .only(bottom: AppDimens.xl),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: const .only(bottom: AppDimens.sm),
            child: Text(
              label.toUpperCase(),
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                letterSpacing: 1.2,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
