import 'package:flutter/widgets.dart';

class CapioRadius {
  static const Radius xs = Radius.circular(4.0);
  static const Radius sm = Radius.circular(8.0);
  static const Radius md = Radius.circular(12.0);
  static const Radius lg = Radius.circular(16.0);
  static const Radius xl = Radius.circular(24.0);
  static const Radius full = Radius.circular(9999.0);
}

class CapioBorderRadius {
  static const BorderRadius xs = BorderRadius.all(CapioRadius.xs);
  static const BorderRadius sm = BorderRadius.all(CapioRadius.sm);
  static const BorderRadius md = BorderRadius.all(CapioRadius.md);
  static const BorderRadius lg = BorderRadius.all(CapioRadius.lg);
  static const BorderRadius xl = BorderRadius.all(CapioRadius.xl);
  static const BorderRadius full = BorderRadius.all(CapioRadius.full);
}
