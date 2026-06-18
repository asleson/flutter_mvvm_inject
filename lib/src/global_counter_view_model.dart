import 'package:flutter/material.dart';
import 'package:flutter_event_component_system/flutter_event_component_system.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_component.dart';
import 'package:inject_annotation/inject_annotation.dart';

@inject
class GlobalCounterViewModel extends ChangeNotifier {
  final GlobalCounterComponent _globalCounterComponent;

  GlobalCounterViewModel(this._globalCounterComponent);

  void initialize(ECSContext ecs) {
    ecs.watch<GlobalCounterComponent>();
  }

  int get globalCounterValue => _globalCounterComponent.value;
}
