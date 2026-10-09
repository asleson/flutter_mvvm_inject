import 'package:flutter_event_component_system/flutter_event_component_system.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_component.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_incremented_event.dart';
import 'package:flutter_mvvm_inject/src/stepped_calculator.dart';
import 'package:inject_annotation/inject_annotation.dart';

@inject
@singleton
final class GlobalCounterSystem extends ECSReactiveSystem {
  final SteppedCalculator _steppedCalculator;
  final GlobalCounterComponent _globalCounterComponent;
  final GlobalCounterIncrementedEvent _globalCounterIncrementedEvent;

  GlobalCounterSystem(
    this._steppedCalculator,
    this._globalCounterComponent,
    this._globalCounterIncrementedEvent,
  );

  @override
  void react() {
    final int newValue = _steppedCalculator.calculate(
      initialValue: _globalCounterComponent.value,
      step: _globalCounterIncrementedEvent.data,
    );
    _globalCounterComponent.update(newValue);
  }

  @override
  Set<Type> get reactsTo => {GlobalCounterIncrementedEvent};

  @override
  Set<Type> get interactsWith => {GlobalCounterComponent};
}
