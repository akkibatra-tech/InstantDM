import 'package:flutter/material.dart';

abstract class AppRadius {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;

  static const BorderRadius r4 = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius r8 = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius r12 = BorderRadius.all(Radius.circular(md));
  static const BorderRadius r16 = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius r24 = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius r32 = BorderRadius.all(Radius.circular(xxl));
  static const BorderRadius circular = BorderRadius.all(Radius.circular(999.0));
}
