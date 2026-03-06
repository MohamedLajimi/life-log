import 'package:flutter/material.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/gradient_button.dart';

class CustomInfoDisplay extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? buttonText;
  final VoidCallback? onButtonPressed;

  const CustomInfoDisplay({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.buttonText,
    this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      children: [
        Icon(icon, size: 42, color: context.colorScheme.primary),
        const SizedBox(height: 16),
        Text(title, style: context.textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: .center,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        if (buttonText != null && onButtonPressed != null)
          Padding(
            padding: const .only(top: 16),
            child: SizedBox(
              width: context.screenWidth * 0.5,
              child: GradientButton(
                onPressed: onButtonPressed,
                text: buttonText!,
              ),
            ),
          ),
      ],
    );
  }
}
