import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/custom_filter_chip.dart';
import 'package:life_log/domain/models/variable.dart';
import 'package:life_log/features/variables/cubit/variables_cubit.dart';
import 'package:life_log/features/variables/cubit/variables_state.dart';

class VariablesFilterBar extends StatelessWidget {
  const VariablesFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VariablesCubit, VariablesState>(
      buildWhen: (prev, current) =>
          prev.filterMode != current.filterMode ||
          prev.typeFilter != current.typeFilter,
      builder: (context, state) {
        final cubit = context.read<VariablesCubit>();
        return SingleChildScrollView(
          scrollDirection: .horizontal,
          padding: const .symmetric(
            horizontal: AppDimens.xl,
            vertical: AppDimens.xs,
          ),
          child: Row(
            children: [
              CustomFilterChip(
                label: 'variables.filter_all'.tr(),
                isSelected: state.filterMode == VariableFilterMode.all,
                onTap: () => cubit.setFilterMode(VariableFilterMode.all),
              ),
              const SizedBox(width: AppDimens.sm),
              CustomFilterChip(
                label: 'variables.filter_defaults'.tr(),
                isSelected: state.filterMode == VariableFilterMode.defaultOnly,
                onTap: () =>
                    cubit.setFilterMode(VariableFilterMode.defaultOnly),
              ),
              const SizedBox(width: AppDimens.sm),
              CustomFilterChip(
                label: 'variables.filter_custom'.tr(),
                isSelected: state.filterMode == VariableFilterMode.customOnly,
                onTap: () => cubit.setFilterMode(VariableFilterMode.customOnly),
              ),
              const SizedBox(width: AppDimens.lg),
              Container(
                width: 1,
                height: AppDimens.xxl,
                color: context.colorScheme.outlineVariant,
              ),
              const SizedBox(width: AppDimens.lg),
              ...VariableType.values.map(
                (type) => Padding(
                  padding: const .only(right: AppDimens.sm),
                  child: CustomFilterChip(
                    label: type.displayName,
                    isSelected: state.typeFilter == type,
                    onTap: () {
                      if (state.typeFilter == type) {
                        cubit.setTypeFilter(null);
                      } else {
                        cubit.setTypeFilter(type);
                      }
                    },
                    isSecondary: true,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
