import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/custom_text_field.dart';

class DurationPicker extends StatefulWidget {
  final int? currentMinutes;
  final ValueChanged<int> onChanged;

  final TextStyle? Function(BuildContext context)? fieldStyleBuilder;

  const DurationPicker({
    super.key,
    this.currentMinutes,
    required this.onChanged,
    this.fieldStyleBuilder,
  });

  @override
  State<DurationPicker> createState() => _DurationPickerState();
}

class _DurationPickerState extends State<DurationPicker> {
  late final TextEditingController _hrController;
  late final TextEditingController _minController;
  late final FocusNode _hrFocusNode;
  late final FocusNode _minFocusNode;

  @override
  void initState() {
    super.initState();
    _hrController = TextEditingController();
    _minController = TextEditingController();
    _hrFocusNode = FocusNode();
    _minFocusNode = FocusNode();

    _hrFocusNode.addListener(_onFocusChange);
    _minFocusNode.addListener(_onFocusChange);

    _sync(widget.currentMinutes);
  }

  @override
  void didUpdateWidget(DurationPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentMinutes != widget.currentMinutes) {
      if (!_hrFocusNode.hasFocus && !_minFocusNode.hasFocus) {
        _sync(widget.currentMinutes);
      }
    }
  }

  @override
  void dispose() {
    _hrFocusNode.dispose();
    _minFocusNode.dispose();
    _hrController.dispose();
    _minController.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!_hrFocusNode.hasFocus && !_minFocusNode.hasFocus) {
      _sync(widget.currentMinutes);
    }
  }

  void _sync(int? totalMinutes) {
    if (totalMinutes == null || totalMinutes == 0) {
      if (_hrController.text.isNotEmpty) _hrController.text = '';
      if (_minController.text.isNotEmpty) _minController.text = '';
    } else {
      final h = totalMinutes ~/ 60;
      final m = totalMinutes % 60;
      final newHr = h > 0 ? h.toString() : '';
      final newMin = m.toString();
      if (_hrController.text != newHr) _hrController.text = newHr;
      if (_minController.text != newMin) _minController.text = newMin;
    }
  }

  void _emit() {
    final h = int.tryParse(_hrController.text) ?? 0;
    final m = int.tryParse(_minController.text) ?? 0;
    widget.onChanged((h * 60) + m);
  }

  TextStyle? _fieldStyle(BuildContext context) {
    if (widget.fieldStyleBuilder != null) {
      return widget.fieldStyleBuilder!(context);
    }
    return context.textTheme.displayMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildTimeField(
          context,
          controller: _hrController,
          focusNode: _hrFocusNode,
          hint: '0',
          unit: 'H ',
          width: 70,
        ),
        Text(
          ':',
          style: _fieldStyle(context)?.copyWith(
            color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
        ),
        _buildTimeField(
          context,
          controller: _minController,
          focusNode: _minFocusNode,
          hint: '00',
          unit: 'M ',
          width: 80,
        ),
      ],
    );
  }

  Widget _buildTimeField(
    BuildContext context, {
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hint,
    required String unit,
    required double width,
  }) {
    final style = _fieldStyle(context);

    return SizedBox(
      width: width,
      child: CustomTextField(
        controller: controller,
        focusNode: focusNode,
        hintText: hint,
        textAlign: .center,
        keyboardType: .number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: style,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.transparent,
          border: .none,
          enabledBorder: .none,
          focusedBorder: .none,
          contentPadding: .zero,
          hintText: hint,
          hintStyle: style?.copyWith(
            color: context.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          ),
          suffixText: unit,
          suffixStyle: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            fontWeight: .w600,
          ),
        ),
        validator: (_) => null,
        onChanged: (_) => _emit(),
      ),
    );
  }
}
