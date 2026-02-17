import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_component.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_incremented_event.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_system.dart';
import 'package:flutter_mvvm_inject/src/stepped_calculator.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// define the mock SteppedCalculator class
class _MockSteppedCalculator extends Mock implements SteppedCalculator {}

void main() {
  group('GlobalCounterSystem Tests', () {
    late _MockSteppedCalculator mockSteppedCalculator;
    late GlobalCounterSystem globalCounterSystem;

    late GlobalCounterComponent globalCounterComponent;
    late GlobalCounterIncrementedEvent globalCounterIncrementedEvent;

    setUp(() {
      // create the mocked SteppedCalculator instance
      mockSteppedCalculator = _MockSteppedCalculator();

      // create the global counter component and event instances
      globalCounterComponent = GlobalCounterComponent();
      globalCounterIncrementedEvent = GlobalCounterIncrementedEvent();

      // create the GlobalCounterSystem instance with the mocked SteppedCalculator and real component/event
      globalCounterSystem = GlobalCounterSystem(
        mockSteppedCalculator,
        globalCounterComponent,
        globalCounterIncrementedEvent,
      );

      // add the system as a listener to the event so it reacts when the event is triggered
      globalCounterIncrementedEvent.addListener(globalCounterSystem);
    });

    test('reacts to GlobalCounterIncrementedEvent', () {
      //
      // ARRANGE
      //

      const int initialValue = 20;
      const int step = 10;
      const int expectedNewValue = initialValue + step;

      // initialize the GlobalCounterComponent with the initial value
      globalCounterComponent.update(initialValue);
      expect(globalCounterComponent.value, initialValue);

      when(
        () => mockSteppedCalculator.calculate(
          initialValue: any(named: 'initialValue'),
          step: any(named: 'step'),
        ),
      ).thenReturn(expectedNewValue);

      //
      // ACT
      //

      globalCounterIncrementedEvent.trigger(step);

      //
      // ASSERT
      //

      // verify that the calculate method was called with the correct parameters
      verify(
        () => mockSteppedCalculator.calculate(
          initialValue: initialValue,
          step: step,
        ),
      ).called(1);

      // verify that the GlobalCounterComponent's value was updated to the expected new value
      expect(globalCounterComponent.value, expectedNewValue);
    });
  });
}
