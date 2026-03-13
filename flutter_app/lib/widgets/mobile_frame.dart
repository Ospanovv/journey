import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class MobileFrame extends StatelessWidget {
  const MobileFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= 460) {
          return child;
        }

        return ColoredBox(
          color: AppColors.gray100,
          child: Center(
            child: SizedBox(
              width: 448,
              height: constraints.maxHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: const Border(
                    left: BorderSide(color: AppColors.gray200),
                    right: BorderSide(color: AppColors.gray200),
                  ),
                  boxShadow: const <BoxShadow>[
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 48,
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
                child: ClipRect(child: child),
              ),
            ),
          ),
        );
      },
    );
  }
}
