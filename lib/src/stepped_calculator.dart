// lib/src/stepped_calculator.dart

import 'package:inject_annotation/inject_annotation.dart';

@inject
@singleton
class SteppedCalculator {
  int calculate({required int initialValue, required int step}) {
    return initialValue + step;
  }
}
