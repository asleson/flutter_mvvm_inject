// test/src/stepped_calculator_test.dart

import 'package:flutter_mvvm_inject/src/stepped_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SteppedCalculator Tests', () {
    test('calculate', () {
      //
      // ARRANGE
      //
      final steppedCalculator = SteppedCalculator();

      //
      // ACT
      //
      final result = steppedCalculator.calculate(initialValue: 3, step: 7);

      //
      // ASSERT
      //
      expect(result, 10);
    });
  });
}
