import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_colors.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class InsightsPreviewCard extends StatelessWidget {
  final double weeklyCompletion;
  final List<double> completionPoints;
  final VoidCallback onTap;

  const InsightsPreviewCard({
    super.key,
    required this.weeklyCompletion,
    required this.completionPoints,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (weeklyCompletion * 100).round();

    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: AppDimens.cardPadding,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    'home.insights_preview'.tr(),
                    style: context.textTheme.titleSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: .w600,
                    ),
                  ),
                  Row(
                    mainAxisSize: .min,
                    children: [
                      Text(
                        'home.view_insights'.tr(),
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.primary,
                          fontWeight: .w600,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 12,
                        color: context.colorScheme.primary,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.lg),

              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          context.colorScheme.primary.withValues(alpha: 0.15),
                          AppColors.primaryLight.withValues(alpha: 0.08),
                        ],
                        begin: .topLeft,
                        end: .bottomRight,
                      ),
                      borderRadius: .circular(16),
                      border: .all(
                        color: context.colorScheme.primary.withValues(
                          alpha: 0.2,
                        ),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: .center,
                      children: [
                        Text(
                          '$pct%',
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: .w800,
                            color: context.colorScheme.primary,
                          ),
                        ),
                        Text(
                          'home.weekly'.tr(),
                          style: context.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppDimens.lg),

                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: CustomPaint(
                        size: .infinite,
                        painter: _MiniSparkPainter(
                          points: completionPoints,
                          color: context.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniSparkPainter extends CustomPainter {
  final List<double> points;
  final Color color;

  _MiniSparkPainter({required this.points, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final path = Path();
    final dx = size.width / (points.length - 1);

    for (int i = 0; i < points.length; i++) {
      final x = i * dx;
      final y = size.height - (points[i].clamp(0, 1) * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        final prevX = (i - 1) * dx;
        final prevY = size.height - (points[i - 1].clamp(0, 1) * size.height);
        final cpX = (prevX + x) / 2;
        path.cubicTo(cpX, prevY, cpX, y, x, y);
      }
    }

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);

    final lastX = (points.length - 1) * dx;
    final lastY = size.height - (points.last.clamp(0, 1) * size.height);
    canvas.drawCircle(Offset(lastX, lastY), 3.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_MiniSparkPainter old) => old.points != points;
}
