import 'dart:math';

extension DoubleExtensions on double {
  double get log2 => log(this) / log(2);
}
