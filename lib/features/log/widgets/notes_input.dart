import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/custom_text_field.dart';
import 'variable_header.dart';

class NotesInput extends StatelessWidget {
  final String? initialValue;
  final ValueChanged<String> onChanged;

  const NotesInput({super.key, this.initialValue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            VariableHeader(
              iconStr: '📝',
              color: context.colorScheme.onSurfaceVariant,
              label: 'log.notes_label'.tr(),
            ),
            const SizedBox(height: AppDimens.md),

            CustomTextField(
              initialValue: initialValue,
              maxLines: 5,
              minLines: 5,
              onChanged: (val) => onChanged(val ?? ''),
              hintText: 'log.notes_hint'.tr(),
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
