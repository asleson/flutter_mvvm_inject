import 'package:flutter_event_component_system/flutter_event_component_system.dart';
import 'package:inject_annotation/inject_annotation.dart';

@inject
@singleton
final class GlobalCounterComponent extends ECSComponent<int> {
  GlobalCounterComponent() : super(0);
}
