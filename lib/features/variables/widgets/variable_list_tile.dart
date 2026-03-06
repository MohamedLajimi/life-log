import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/variable_icon.dart';
import 'package:life_log/domain/models/variable.dart';

class VariableListTile extends StatelessWidget {
  final Variable variable;
  final VoidCallback onToggleActive;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;
  final bool showDragHandle;

  const VariableListTile({
    super.key,
    required this.variable,
    required this.onToggleActive,
    this.onDelete,
    this.onTap,
    required this.showDragHandle,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(variable.id),
      direction: variable.isDefault ? .none : .endToStart,
      background: Container(
        margin: const .symmetric(vertical: AppDimens.xs),
        decoration: BoxDecoration(
          color: context.colorScheme.error,
          borderRadius: .circular(AppDimens.radiusMd),
        ),
        alignment: .centerRight,
        padding: const .only(right: AppDimens.xxl),
        child: Icon(
          CupertinoIcons.delete,
          color: context.colorScheme.onError,
          size: AppDimens.iconSizeLarge,
        ),
      ),
      confirmDismiss: (direction) async {
        if (variable.isDefault) return false;
        if (onDelete != null) onDelete!();
        return false;
      },
      child: Card(
        margin: const .only(bottom: AppDimens.sm),
        child: Opacity(
          opacity: variable.isActive ? 1.0 : 0.5,
          child: ListTile(
            leading: VariableIcon(
              iconStr: variable.icon,
              size: 24,
              color: Color(variable.color),
            ),
            title: Text(variable.displayName),
            subtitle: Text(variable.type.displayName),
            trailing: Row(
              mainAxisSize: .min,
              children: [
                if (variable.isDefault)
                  Container(
                    padding: const .symmetric(
                      horizontal: AppDimens.sm,
                      vertical: AppDimens.xs,
                    ),
                    decoration: BoxDecoration(
                      color: context.colorScheme.primaryContainer,
                      borderRadius: .circular(AppDimens.radiusSm),
                    ),
                    child: Text(
                      'DEFAULT',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.secondary,
                        fontSize: 9,
                        fontWeight: .w700,
                        letterSpacing: 0.8,
                      ),
                    ),
                  )
                else
                  IconButton(
                    icon: Icon(
                      Icons.edit_rounded,
                      size: 20,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                    onPressed: onTap,
                  ),
                const SizedBox(width: AppDimens.sm),
                Switch(
                  value: variable.isActive,
                  onChanged: (val) {
                    HapticFeedback.lightImpact();
                    onToggleActive();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
