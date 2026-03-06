import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/custom_text_field.dart';
import 'variable_header.dart';

class NumberInput extends StatefulWidget {
  final String label;
  final String icon;
  final Color color;
  final num? currentValue;
  final num minValue;
  final num maxValue;
  final num step;
  final String? unit;
  final ValueChanged<num> onChanged;

  const NumberInput({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    this.currentValue,
    this.minValue = 0,
    this.maxValue = 999,
    this.step = 1,
    this.unit,
    required this.onChanged,
  });

  @override
  State<NumberInput> createState() => _NumberInputState();
}

class _NumberInputState extends State<NumberInput> {
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: _formatValue(widget.currentValue),
    );
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        if (widget.currentValue != null) {
          final formatted = _formatValue(widget.currentValue);
          if (_controller.text != formatted) {
            _controller.text = formatted;
          }
        }
      }
    });
  }

  String _formatValue(num? value) {
    if (value == null) return '';
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  @override
  void didUpdateWidget(NumberInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentValue != widget.currentValue) {
      if (!_focusNode.hasFocus) {
        final formatted = _formatValue(widget.currentValue);
        if (_controller.text != formatted) {
          _controller.text = formatted;
        }
      }
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _increment() {
    final current = widget.currentValue ?? 0;
    final next = (current + widget.step).clamp(
      widget.minValue,
      widget.maxValue,
    );
    _controller.text = _formatValue(next);
    widget.onChanged(next);
  }

  void _decrement() {
    final current = widget.currentValue ?? 0;
    final next = (current - widget.step).clamp(
      widget.minValue,
      widget.maxValue,
    );
    _controller.text = _formatValue(next);
    widget.onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: AppDimens.cardPadding,
        child: Column(
          crossAxisAlignment: .start,
          children: [
            VariableHeader(
              iconStr: widget.icon,
              color: widget.color,
              label: widget.label,
            ),
            const SizedBox(height: AppDimens.lg),

            Row(
              mainAxisAlignment: .center,
              children: [
                _CircleButton(
                  icon: Icons.remove,
                  onTap: _decrement,
                  color: widget.color,
                  context: context,
                ),
                const SizedBox(width: AppDimens.xxl),

                SizedBox(
                  width: 80,
                  child: CustomTextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    hintText: '0',
                    textAlign: .center,
                    keyboardType: .number,
                    style: context.textTheme.displaySmall?.copyWith(
                      fontWeight: .w700,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.transparent,
                      border: .none,
                      enabledBorder: .none,
                      focusedBorder: .none,
                      contentPadding: .zero,
                      hintText: '0',
                      hintStyle: context.textTheme.displaySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.5,
                        ),
                        fontWeight: .w700,
                      ),
                    ),
                    onChanged: (text) {
                      final parsed = num.tryParse(text ?? '');
                      if (parsed != null) {
                        widget.onChanged(
                          parsed.clamp(widget.minValue, widget.maxValue),
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(width: AppDimens.xxl),

                _CircleButton(
                  icon: Icons.add,
                  onTap: _increment,
                  color: widget.color,
                  context: context,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final BuildContext context;

  const _CircleButton({
    required this.icon,
    required this.onTap,
    required this.color,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: .circular(AppDimens.radiusMd),
          border: .all(color: context.colorScheme.outlineVariant),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}
