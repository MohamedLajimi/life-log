import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? iconColor;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? AppColors.primaryLight;

    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    color.withValues(alpha: 0.2),
                    color.withValues(alpha: 0.05),
                  ],
                  begin: .topLeft,
                  end: .bottomRight,
                ),
                borderRadius: .circular(12),
                border: .all(color: color.withValues(alpha: 0.15)),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: AppDimens.lg),

            Expanded(
              child: Text(
                title,
                style: context.textTheme.bodyMedium?.copyWith(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
