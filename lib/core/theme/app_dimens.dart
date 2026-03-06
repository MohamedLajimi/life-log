import 'package:flutter/material.dart';

abstract final class AppDimens {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;
  static const double massive = 48;

  static const EdgeInsets pagePadding = .symmetric(horizontal: xl);
  static const EdgeInsets pageWithTop = .fromLTRB(xl, lg, xl, 0);

  static const EdgeInsets cardPadding = .all(lg);
  static const EdgeInsets cardPaddingLarge = .all(xl);

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusXxl = 24;
  static const double radiusFull = 999;

  static BorderRadius borderRadiusSm = .circular(radiusSm);
  static BorderRadius borderRadiusMd = .circular(radiusMd);
  static BorderRadius borderRadiusLg = .circular(radiusLg);
  static BorderRadius borderRadiusXl = .circular(radiusXl);
  static BorderRadius borderRadiusXxl = .circular(radiusXxl);
  static BorderRadius borderRadiusFull = .circular(radiusFull);

  static const double buttonHeight = 56;
  static const double buttonHeightSmall = 44;
  static const double chipHeight = 44;
  static const double iconSize = 22;
  static const double iconSizeLarge = 28;
  static const double navBarHeight = 70;
  static const double appBarHeight = 56;

  static const double fabSize = 56;
}
