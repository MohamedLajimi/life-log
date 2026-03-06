import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';
import 'package:life_log/core/widgets/variable_icon.dart';
import 'package:life_log/domain/models/variable_summary.dart';
import 'package:life_log/features/insights/widgets/charts/compare_overlay_chart.dart';

class CompareVariablesSheet extends StatefulWidget {
  final List<VariableSummary> summaries;

  const CompareVariablesSheet({super.key, required this.summaries});

  static void show(BuildContext context, List<VariableSummary> summaries) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.colorScheme.surface,
      builder: (_) => CompareVariablesSheet(summaries: summaries),
    );
  }

  @override
  State<CompareVariablesSheet> createState() => _CompareVariablesSheetState();
}

class _CompareVariablesSheetState extends State<CompareVariablesSheet> {
  String? _selectedIdA;
  String? _selectedIdB;

  @override
  Widget build(BuildContext context) {
    final hasSelection = _selectedIdA != null && _selectedIdB != null;

    return Container(
      constraints: BoxConstraints(maxHeight: context.screenHeight * 0.8),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const .symmetric(horizontal: AppDimens.xl),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'insights.compare_title'.tr(),
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            const Divider(height: AppDimens.xxl),

            _VariableSelector(
              label: 'insights.compare_variable'.tr(args: ['A']),
              selectedId: _selectedIdA,
              excludeId: _selectedIdB,
              summaries: widget.summaries,
              onSelected: (id) => setState(() => _selectedIdA = id),
            ),
            const SizedBox(height: AppDimens.sm),

            const Icon(Icons.compare_arrows_rounded, size: 20),
            const SizedBox(height: AppDimens.sm),

            _VariableSelector(
              label: 'insights.compare_variable'.tr(args: ['B']),
              selectedId: _selectedIdB,
              excludeId: _selectedIdA,
              summaries: widget.summaries,
              onSelected: (id) => setState(() => _selectedIdB = id),
            ),
            const SizedBox(height: AppDimens.lg),

            if (hasSelection) _buildComparison(context),

            SizedBox(height: context.bottomPadding + AppDimens.xl),
          ],
        ),
      ),
    );
  }

  Widget _buildComparison(BuildContext context) {
    final sumA = widget.summaries.firstWhere(
      (s) => s.variable.id == _selectedIdA,
    );
    final sumB = widget.summaries.firstWhere(
      (s) => s.variable.id == _selectedIdB,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.xl),
      child: SizedBox(
        height: 220,
        child: CompareOverlayChart(
          dataPointsA: sumA.dataPoints,
          dataPointsB: sumB.dataPoints,
          nameA: sumA.variable.displayName,
          nameB: sumB.variable.displayName,
          colorA: Color(sumA.variable.color),
          colorB: Color(sumB.variable.color),
        ),
      ),
    );
  }
}

class _VariableSelector extends StatelessWidget {
  final String label;
  final String? selectedId;
  final String? excludeId;
  final List<VariableSummary> summaries;
  final ValueChanged<String> onSelected;

  const _VariableSelector({
    required this.label,
    required this.selectedId,
    required this.excludeId,
    required this.summaries,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final items = summaries.where((s) => s.variable.id != excludeId).toList();

    return Padding(
      padding: const .symmetric(horizontal: AppDimens.xl),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            label,
            style: context.textTheme.labelSmall?.copyWith(fontWeight: .w500),
          ),
          const SizedBox(height: AppDimens.xs),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(width: 6),
              itemBuilder: (context, index) {
                final s = items[index];
                final isSelected = s.variable.id == selectedId;
                final varColor = Color(s.variable.color);

                return GestureDetector(
                  onTap: () => onSelected(s.variable.id),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const .symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? varColor.withValues(alpha: 0.15)
                          : context.colorScheme.surface,
                      borderRadius: .circular(AppDimens.radiusFull),
                      border: .all(
                        color: isSelected
                            ? varColor
                            : context.colorScheme.outline,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: .min,
                      children: [
                        VariableIcon(
                          iconStr: s.variable.icon,
                          color: varColor,
                          size: 14,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          s.variable.displayName,
                          style: context.textTheme.labelMedium?.copyWith(
                            color: isSelected
                                ? varColor
                                : context.colorScheme.onSurfaceVariant,
                            fontWeight: isSelected ? .w600 : .w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
