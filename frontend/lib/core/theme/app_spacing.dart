import 'package:flutter/material.dart';

abstract class AppSpacing {
  static const double xxxs = 2.0;
  static const double xxs = 4.0;
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 16.0;
  static const double lg = 20.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 48.0;
  static const double huge = 64.0;

  // EdgeInsets Helpers
  static const EdgeInsets p4 = EdgeInsets.all(xxs);
  static const EdgeInsets p8 = EdgeInsets.all(xs);
  static const EdgeInsets p12 = EdgeInsets.all(sm);
  static const EdgeInsets p16 = EdgeInsets.all(md);
  static const EdgeInsets p20 = EdgeInsets.all(lg);
  static const EdgeInsets p24 = EdgeInsets.all(xl);
  static const EdgeInsets p32 = EdgeInsets.all(xxl);

  // Horizontal Padding
  static const EdgeInsets px16 = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets px24 = EdgeInsets.symmetric(horizontal: xl);

  // Vertical Padding
  static const EdgeInsets py12 = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets py16 = EdgeInsets.symmetric(vertical: md);

  // SizedBox Helpers
  static const SizedBox gap4 = SizedBox(width: xxs, height: xxs);
  static const SizedBox gap8 = SizedBox(width: xs, height: xs);
  static const SizedBox gap12 = SizedBox(width: sm, height: sm);
  static const SizedBox gap16 = SizedBox(width: md, height: md);
  static const SizedBox gap20 = SizedBox(width: lg, height: lg);
  static const SizedBox gap24 = SizedBox(width: xl, height: xl);
  static const SizedBox gap32 = SizedBox(width: xxl, height: xxl);
}
