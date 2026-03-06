import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const SettingsSection({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Padding(
          padding: const .only(left: AppDimens.xs, bottom: AppDimens.sm),
          child: Text(
            title,
            style: context.textTheme.titleSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Card(child: Column(children: _buildDividedList())),
      ],
    );
  }

  List<Widget> _buildDividedList() {
    final items = <Widget>[];
    for (int i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i < children.length - 1) {
        items.add(
          const Padding(
            padding: .only(left: 56),
            child: Divider(height: 0.5, thickness: 0.5),
          ),
        );
      }
    }
    return items;
  }
}
