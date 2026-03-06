import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/widgets/custom_text_field.dart';
import 'package:life_log/features/variables/cubit/variables_cubit.dart';

class VariablesSearchBar extends StatelessWidget {
  const VariablesSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<VariablesCubit>();
    return Padding(
      padding: const .symmetric(
        horizontal: AppDimens.xl,
        vertical: AppDimens.sm,
      ),
      child: CustomTextField(
        onChanged: (query) =>
            query != null ? cubit.setSearchQuery(query) : null,
        hintText: 'variables.search_variables'.tr(),
        prefixIcon: Icons.search,
      ),
    );
  }
}
