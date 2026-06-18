import 'package:flutter_event_component_system/flutter_event_component_system.dart';
import 'package:flutter_mvvm_inject/src/app.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_component.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_incremented_event.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_system.dart';
import 'package:inject_annotation/inject_annotation.dart';

@inject
@singleton
final class GlobalCounterFeature extends ECSFeature {
  GlobalCounterFeature({
    required GlobalCounterComponent globalCounterComponent,
    required GlobalCounterSystem globalCounterSystem,
    required GlobalCounterIncrementedEvent globalCounterIncrementedEvent,
  }) {
    addEntity(globalCounterComponent);
    addSystem(globalCounterSystem);
    addEntity(globalCounterIncrementedEvent);
  }
}

@module
final class EcsModule {
  @provides
  @singleton
  Set<ECSFeature> provideEcsFeatures(
    GlobalCounterFeature globalCounterFeature,
  ) => {globalCounterFeature};

  // build the ECSManager with the provided features so it's ready and available for injection in the app
  @provides
  @singleton
  ECSManager provideEcsManager(Set<ECSFeature> features) =>
      ECSManager(name: appName, features: features);
}
