import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';

class VariableColorSelector extends StatelessWidget {
  final Color selectedColor;
  final List<Color> colorOptions;
  final ValueChanged<Color> onChanged;

  const VariableColorSelector({
    super.key,
    required this.selectedColor,
    required this.colorOptions,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 6,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: colorOptions.length,
          itemBuilder: (context, index) {
            final color = colorOptions[index];
            final isSelected = color == selectedColor;
            return GestureDetector(
              onTap: () => onChanged(color),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: color,
                  shape: .circle,
                  border: .all(
                    color: isSelected ? Colors.white : Colors.transparent,
                    width: isSelected ? 3 : 0,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: color.withValues(alpha: 0.5),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ]
                      : [],
                ),
                child: isSelected
                    ? const Icon(Icons.check, color: Colors.white, size: 24)
                    : null,
              ),
            );
          },
        ),
      ),
    );
  }
}
