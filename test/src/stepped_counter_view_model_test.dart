// test/src/stepped_counter_view_model_test.dart

import 'package:flutter_mvvm_inject/src/stepped_calculator.dart';
import 'package:flutter_mvvm_inject/src/stepped_counter_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

const int _seed = 3;
const int _step = 5;

// define the mock SteppedCalculator class
class _MockSteppedCalculator extends Mock implements SteppedCalculator {}

void main() {
  group('SteppedCounterViewModel Tests', () {
    late _MockSteppedCalculator mockSteppedCalculator;
    late SteppedCounterViewModel viewModel;

    setUp(() {
      // create the mocked SteppedCalculator instance
      mockSteppedCalculator = _MockSteppedCalculator();

      // create the view model instance and initialize it
      viewModel = SteppedCounterViewModel(
        steppedCalculator: mockSteppedCalculator,
      )..initialize(seed: _seed, step: _step);
    });

    test('calculate stepped value', () {
      //
      // ARRANGE
      //

      // mock the calculate method to return a fixed value
      final int expectedCalculatedValue = _seed + _step;
      when(
        () => mockSteppedCalculator.calculate(
          initialValue: any(named: 'initialValue'),
          step: any(named: 'step'),
        ),
      ).thenReturn(expectedCalculatedValue);

      // define a notifier call count and add a listener to count notifyListeners calls
      int notifierCallCount = 0;
      viewModel.addListener(() {
        notifierCallCount++;
      });

      //
      // ACT: simulate pressing the button to step the value
      //
      viewModel.stepValue();

      //
      // ASSERT
      //

      // verify the view model's steppedValue from the calculator
      expect(viewModel.steppedValue, expectedCalculatedValue);

      // verify that notifyListeners was called once
      expect(notifierCallCount, 1);

      // verify that the calculate method was called once with correct parameters
      final verificationResult = verify(
        () => mockSteppedCalculator.calculate(
          initialValue: captureAny(named: 'initialValue'),
          step: captureAny(named: 'step'),
        ),
      );
      expect(verificationResult.callCount, 1);
      expect(verificationResult.captured, [_seed, _step]);
    });

    test('button text', () {
      //
      // ACT
      //
      final result = viewModel.buttonText;

      //
      // ASSERT
      //
      expect(result, 'Step Value by 5');
    });
  });
}
