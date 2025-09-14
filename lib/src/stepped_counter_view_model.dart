// lib/src/stepped_counter_view_model.dart

import 'package:flutter/foundation.dart';
import 'package:flutter_mvvm_inject/src/stepped_calculator.dart';
import 'package:inject_annotation/inject_annotation.dart';

@inject
class SteppedCounterViewModel extends ChangeNotifier {
  final SteppedCalculator _steppedCalculator;
  late int _step;
  late int _steppedValue;

  SteppedCounterViewModel({required SteppedCalculator steppedCalculator})
    : _steppedCalculator = steppedCalculator;

  void initialize({required int seed, required int step}) {
    _step = step;
    _steppedValue = seed;
  }

  int get steppedValue => _steppedValue;

  String get buttonText => 'Step Value by $_step';

  void stepValue() {
    _steppedValue = _steppedCalculator.calculate(
      initialValue: _steppedValue,
      step: _step,
    );
    notifyListeners();
  }
}
