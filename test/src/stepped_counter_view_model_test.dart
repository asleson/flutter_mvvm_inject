// test/src/stepped_counter_view_model_test.dart

import 'package:flutter_event_component_system/flutter_event_component_system.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_incremented_event.dart';
import 'package:flutter_mvvm_inject/src/stepped_calculator.dart';
import 'package:flutter_mvvm_inject/src/stepped_counter_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

const int _seed = 3;
const int _step = 5;

// define the mock SteppedCalculator class
class _MockSteppedCalculator extends Mock implements SteppedCalculator {}

// define a mock ECSEntityListener class to listen for events
class _MockECSEntityListener extends Mock implements ECSEntityListener {}

void main() {
  group('SteppedCounterViewModel Tests', () {
    late _MockSteppedCalculator mockSteppedCalculator;
    late GlobalCounterIncrementedEvent globalCounterIncrementedEvent;
    late _MockECSEntityListener mockECSEntityListener;
    late SteppedCounterViewModel viewModel;
    bool isGlobalCounterIncrementedEventTriggered = false;

    setUp(() {
      // create the mocked SteppedCalculator instance
      mockSteppedCalculator = _MockSteppedCalculator();

      // create the mocked GlobalCounterIncrementedEvent instance
      globalCounterIncrementedEvent = GlobalCounterIncrementedEvent();
      registerFallbackValue(globalCounterIncrementedEvent);

      // create the mocked ECSEntityListener and add it to the event to listen for changes
      mockECSEntityListener = _MockECSEntityListener();
      globalCounterIncrementedEvent.addListener(mockECSEntityListener);
      when(() => mockECSEntityListener.onEntityChanged(any())).thenAnswer((
        invocation,
      ) {
        // indicate that the event was triggered by setting the flag to true
        isGlobalCounterIncrementedEventTriggered = true;
      });

      // create the view model instance and initialize it
      viewModel = SteppedCounterViewModel(
        mockSteppedCalculator,
        globalCounterIncrementedEvent,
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

      // verify that the global counter incremented event was triggered with the correct increment
      expect(isGlobalCounterIncrementedEventTriggered, true);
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
