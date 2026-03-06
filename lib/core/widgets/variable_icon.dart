import 'package:flutter/material.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/utils/app_icons.dart';

class VariableIcon extends StatelessWidget {
  final String iconStr;
  final double size;
  final Color? color;

  const VariableIcon({
    super.key,
    required this.iconStr,
    this.size = 24,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    if (AppIcons.icons.containsKey(iconStr)) {
      return Icon(
        AppIcons.icons[iconStr],
        size: size,
        color: color ?? context.colorScheme.onSurface,
      );
    }

    if (iconStr.startsWith('0x')) {
      final codePoint = int.tryParse(iconStr.substring(2), radix: 16);
      if (codePoint != null) {
        return Icon(
          IconData(codePoint, fontFamily: 'MaterialIcons'),
          size: size,
          color: color ?? context.colorScheme.onSurface,
        );
      }
    }

    final fallbackCodePoint = int.tryParse(iconStr, radix: 16);
    if (fallbackCodePoint != null && iconStr.length > 2) {
      return Icon(
        IconData(fallbackCodePoint, fontFamily: 'MaterialIcons'),
        size: size,
        color: color ?? context.colorScheme.onSurface,
      );
    }

    return Text(iconStr, style: TextStyle(fontSize: size));
  }
}
