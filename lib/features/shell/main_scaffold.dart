import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:life_log/core/utils/constants.dart';
import 'package:life_log/core/theme/app_dimens.dart';
import 'package:life_log/core/theme/theme_extension.dart';

class MainScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScaffold({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final bottomPadding = context.bottomPadding;

    return Scaffold(
      extendBody: true,
      body: navigationShell,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/log'),
        child: Icon(
          CupertinoIcons.plus,
          color: context.colorScheme.onPrimary,
          size: 26,
        ),
      ),
      bottomNavigationBar: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const .only(
                topLeft: .circular(AppDimens.radiusXl),
                topRight: .circular(AppDimens.radiusXl),
              ),
              color: context.colorScheme.onSurface.withValues(alpha: 0.05),
              border: Border(
                top: BorderSide(
                  color: context.colorScheme.onSurface.withValues(alpha: 0.12),
                  width: 0.5,
                ),
              ),
            ),
            padding: .only(
              top: 10,
              bottom: bottomPadding > 0 ? bottomPadding : 14,
            ),
            child: Row(
              mainAxisAlignment: .spaceAround,
              children: List.generate(AppConstants.navBarIcons.length, (i) {
                final isSelected = navigationShell.currentIndex == i;
                final color = isSelected
                    ? context.colorScheme.primary
                    : context.colorScheme.onSurface.withValues(alpha: 0.4);

                return GestureDetector(
                  onTap: () => navigationShell.goBranch(
                    i,
                    initialLocation: i == navigationShell.currentIndex,
                  ),
                  behavior: .opaque,
                  child: SizedBox(
                    width: 70,
                    child: Column(
                      mainAxisSize: .min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOutCubic,
                          width: 44,
                          height: 30,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? context.colorScheme.primary.withValues(
                                    alpha: 0.15,
                                  )
                                : Colors.transparent,
                            borderRadius: .circular(AppDimens.radiusMd),
                          ),
                          child: Icon(
                            isSelected
                                ? AppConstants.navBarIcons[i].$2
                                : AppConstants.navBarIcons[i].$1,
                            color: color,
                            size: 22,
                          ),
                        ),
                        const SizedBox(height: AppDimens.xs),
                        Text(
                          AppConstants.navBarIcons[i].$3.tr(),
                          style: context.textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            fontWeight: isSelected ? .w600 : .w400,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
