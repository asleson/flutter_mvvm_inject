// lib/src/stepped_counter_view_model.dart

import 'package:flutter/foundation.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_incremented_event.dart';
import 'package:flutter_mvvm_inject/src/stepped_calculator.dart';
import 'package:inject_annotation/inject_annotation.dart';

@inject
class SteppedCounterViewModel extends ChangeNotifier {
  final SteppedCalculator _steppedCalculator;
  final GlobalCounterIncrementedEvent _globalCounterIncrementedEvent;
  late int _step;
  late int _steppedValue;

  SteppedCounterViewModel(
    this._steppedCalculator,
    this._globalCounterIncrementedEvent,
  );

  Future<void> initialize({required int seed, required int step}) async {
    _step = step;
    _steppedValue = seed;

    // if this delay is not here, the global counter will be zero at startup,
    // instead of showing 10 (the sum of the seed values).
    // WHY?  It seems like the Event's listeners are not yet registered?
    // Am I doing something wrong?
    await Future.delayed(const Duration(milliseconds: 5));
    _triggerGlobalCounterIncrementedEvent(seed);
  }

  int get steppedValue => _steppedValue;

  String get buttonText => 'Step Value by $_step';

  void stepValue() {
    _steppedValue = _steppedCalculator.calculate(
      initialValue: _steppedValue,
      step: _step,
    );
    _triggerGlobalCounterIncrementedEvent(_step);
    notifyListeners();
  }

  void _triggerGlobalCounterIncrementedEvent(int increment) =>
      _globalCounterIncrementedEvent.trigger(increment);
}
