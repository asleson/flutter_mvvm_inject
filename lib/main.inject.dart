// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// Generator: inject.dart
// https://pub.dev/packages/inject_annotation
// **************************************************************************

// ignore_for_file: type=lint, type=warning
// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter/src/foundation/key.dart' as _i4;
import 'package:flutter/src/widgets/framework.dart' as _i18;
import 'package:flutter_event_component_system/src/base/ecs_base.dart' as _i6;
import 'package:inject_annotation/inject_annotation.dart' as _i5;
import 'package:inject_flutter/src/view_model_factory.dart' as _i17;

import 'main.dart' as _i1;
import 'src/app.dart' as _i3;
import 'src/global_counter.dart' as _i8;
import 'src/global_counter_feature/global_counter_component.dart' as _i7;
import 'src/global_counter_feature/global_counter_feature.dart' as _i2;
import 'src/global_counter_feature/global_counter_incremented_event.dart'
    as _i9;
import 'src/global_counter_feature/global_counter_system.dart' as _i10;
import 'src/global_counter_view_model.dart' as _i11;
import 'src/home_screen.dart' as _i12;
import 'src/home_screen_view_model.dart' as _i13;
import 'src/stepped_calculator.dart' as _i14;
import 'src/stepped_counter.dart' as _i15;
import 'src/stepped_counter_view_model.dart' as _i16;

class AppComponent$Component implements _i1.AppComponent {
  factory AppComponent$Component.create({_i2.EcsModule? ecsModule}) =>
      AppComponent$Component._(ecsModule ?? _i2.EcsModule());

  AppComponent$Component._(_i2.EcsModule ecsModule) {
    final steppedCalculator$Provider = _SteppedCalculator$Provider();
    final globalCounterIncrementedEvent$Provider =
        _GlobalCounterIncrementedEvent$Provider();
    final steppedCounterViewModel$Provider = _SteppedCounterViewModel$Provider(
      steppedCalculator$Provider,
      globalCounterIncrementedEvent$Provider,
    );
    final viewModelFactoryOfSteppedCounterViewModel$Provider =
        _ViewModelFactoryOfSteppedCounterViewModel$Provider(
          steppedCounterViewModel$Provider,
        );
    final steppedCounterFactory$Provider = _SteppedCounterFactory$Provider(
      viewModelFactoryOfSteppedCounterViewModel$Provider,
    );
    final homeScreenViewModel$Provider = _HomeScreenViewModel$Provider();
    final viewModelFactoryOfHomeScreenViewModel$Provider =
        _ViewModelFactoryOfHomeScreenViewModel$Provider(
          homeScreenViewModel$Provider,
        );
    final globalCounterComponent$Provider = _GlobalCounterComponent$Provider();
    final globalCounterViewModel$Provider = _GlobalCounterViewModel$Provider(
      globalCounterComponent$Provider,
    );
    final viewModelFactoryOfGlobalCounterViewModel$Provider =
        _ViewModelFactoryOfGlobalCounterViewModel$Provider(
          globalCounterViewModel$Provider,
        );
    final globalCounterDisplayFactory$Provider =
        _GlobalCounterDisplayFactory$Provider(
          viewModelFactoryOfGlobalCounterViewModel$Provider,
        );
    final globalCounterFactory$Provider = _GlobalCounterFactory$Provider(
      globalCounterDisplayFactory$Provider,
    );
    final homeScreenFactory$Provider = _HomeScreenFactory$Provider(
      steppedCounterFactory$Provider,
      viewModelFactoryOfHomeScreenViewModel$Provider,
      globalCounterFactory$Provider,
    );
    final globalCounterSystem$Provider = _GlobalCounterSystem$Provider(
      steppedCalculator$Provider,
      globalCounterComponent$Provider,
      globalCounterIncrementedEvent$Provider,
    );
    final globalCounterFeature$Provider = _GlobalCounterFeature$Provider(
      globalCounterComponent$Provider,
      globalCounterSystem$Provider,
      globalCounterIncrementedEvent$Provider,
    );
    final setOfECSFeature$Provider = _SetOfECSFeature$Provider(
      globalCounterFeature$Provider,
      ecsModule,
    );
    final eCSManager$Provider = _ECSManager$Provider(
      setOfECSFeature$Provider,
      ecsModule,
    );
    _appFactory$Provider = _AppFactory$Provider(
      homeScreenFactory$Provider,
      setOfECSFeature$Provider,
      eCSManager$Provider,
    );
  }

  late final _AppFactory$Provider _appFactory$Provider;

  @override
  _i3.AppFactory get appFactory => _appFactory$Provider.get();
}

class _AppFactory$Factory implements _i3.AppFactory {
  const _AppFactory$Factory(
    this._homeScreenFactory$Provider,
    this._setOfECSFeature$Provider,
    this._eCSManager$Provider,
  );

  final _HomeScreenFactory$Provider _homeScreenFactory$Provider;

  final _SetOfECSFeature$Provider _setOfECSFeature$Provider;

  final _ECSManager$Provider _eCSManager$Provider;

  @override
  _i3.App create({_i4.Key? key}) => _i3.App(
    key: key,
    homeScreenFactory: _homeScreenFactory$Provider.get(),
    ecsFeatures: _setOfECSFeature$Provider.get(),
    ecsManager: _eCSManager$Provider.get(),
  );
}

class _AppFactory$Provider implements _i5.Provider<_i3.AppFactory> {
  _AppFactory$Provider(
    this._homeScreenFactory$Provider,
    this._setOfECSFeature$Provider,
    this._eCSManager$Provider,
  );

  final _HomeScreenFactory$Provider _homeScreenFactory$Provider;

  final _SetOfECSFeature$Provider _setOfECSFeature$Provider;

  final _ECSManager$Provider _eCSManager$Provider;

  late final _i3.AppFactory _factory = _AppFactory$Factory(
    _homeScreenFactory$Provider,
    _setOfECSFeature$Provider,
    _eCSManager$Provider,
  );

  @override
  _i3.AppFactory get() => _factory;
}

class _ECSManager$Provider implements _i5.Provider<_i6.ECSManager> {
  _ECSManager$Provider(this._setOfECSFeature$Provider, this._module);

  final _SetOfECSFeature$Provider _setOfECSFeature$Provider;

  final _i2.EcsModule _module;

  late final _i6.ECSManager _singleton = _create();

  _i6.ECSManager _create() =>
      _module.provideEcsManager(_setOfECSFeature$Provider.get());

  @override
  _i6.ECSManager get() => _singleton;
}

class _GlobalCounterComponent$Provider
    implements _i5.Provider<_i7.GlobalCounterComponent> {
  _GlobalCounterComponent$Provider();

  late final _i7.GlobalCounterComponent _singleton = _create();

  _i7.GlobalCounterComponent _create() => _i7.GlobalCounterComponent();

  @override
  _i7.GlobalCounterComponent get() => _singleton;
}

class _GlobalCounterDisplayFactory$Factory
    implements _i8.GlobalCounterDisplayFactory {
  const _GlobalCounterDisplayFactory$Factory(
    this._viewModelFactoryOfGlobalCounterViewModel$Provider,
  );

  final _ViewModelFactoryOfGlobalCounterViewModel$Provider
  _viewModelFactoryOfGlobalCounterViewModel$Provider;

  @override
  _i8.GlobalCounterDisplay create({_i4.Key? key}) => _i8.GlobalCounterDisplay(
    key: key,
    viewModelFactory: _viewModelFactoryOfGlobalCounterViewModel$Provider.get(),
  );
}

class _GlobalCounterDisplayFactory$Provider
    implements _i5.Provider<_i8.GlobalCounterDisplayFactory> {
  _GlobalCounterDisplayFactory$Provider(
    this._viewModelFactoryOfGlobalCounterViewModel$Provider,
  );

  final _ViewModelFactoryOfGlobalCounterViewModel$Provider
  _viewModelFactoryOfGlobalCounterViewModel$Provider;

  late final _i8.GlobalCounterDisplayFactory _factory =
      _GlobalCounterDisplayFactory$Factory(
        _viewModelFactoryOfGlobalCounterViewModel$Provider,
      );

  @override
  _i8.GlobalCounterDisplayFactory get() => _factory;
}

class _GlobalCounterFactory$Factory implements _i8.GlobalCounterFactory {
  const _GlobalCounterFactory$Factory(
    this._globalCounterDisplayFactory$Provider,
  );

  final _GlobalCounterDisplayFactory$Provider
  _globalCounterDisplayFactory$Provider;

  @override
  _i8.GlobalCounter create({_i4.Key? key}) => _i8.GlobalCounter(
    key: key,
    globalCounterDisplayFactory: _globalCounterDisplayFactory$Provider.get(),
  );
}

class _GlobalCounterFactory$Provider
    implements _i5.Provider<_i8.GlobalCounterFactory> {
  _GlobalCounterFactory$Provider(this._globalCounterDisplayFactory$Provider);

  final _GlobalCounterDisplayFactory$Provider
  _globalCounterDisplayFactory$Provider;

  late final _i8.GlobalCounterFactory _factory = _GlobalCounterFactory$Factory(
    _globalCounterDisplayFactory$Provider,
  );

  @override
  _i8.GlobalCounterFactory get() => _factory;
}

class _GlobalCounterFeature$Provider
    implements _i5.Provider<_i2.GlobalCounterFeature> {
  _GlobalCounterFeature$Provider(
    this._globalCounterComponent$Provider,
    this._globalCounterSystem$Provider,
    this._globalCounterIncrementedEvent$Provider,
  );

  final _GlobalCounterComponent$Provider _globalCounterComponent$Provider;

  final _GlobalCounterSystem$Provider _globalCounterSystem$Provider;

  final _GlobalCounterIncrementedEvent$Provider
  _globalCounterIncrementedEvent$Provider;

  late final _i2.GlobalCounterFeature _singleton = _create();

  _i2.GlobalCounterFeature _create() => _i2.GlobalCounterFeature(
    globalCounterComponent: _globalCounterComponent$Provider.get(),
    globalCounterSystem: _globalCounterSystem$Provider.get(),
    globalCounterIncrementedEvent: _globalCounterIncrementedEvent$Provider
        .get(),
  );

  @override
  _i2.GlobalCounterFeature get() => _singleton;
}

class _GlobalCounterIncrementedEvent$Provider
    implements _i5.Provider<_i9.GlobalCounterIncrementedEvent> {
  _GlobalCounterIncrementedEvent$Provider();

  late final _i9.GlobalCounterIncrementedEvent _singleton = _create();

  _i9.GlobalCounterIncrementedEvent _create() =>
      _i9.GlobalCounterIncrementedEvent();

  @override
  _i9.GlobalCounterIncrementedEvent get() => _singleton;
}

class _GlobalCounterSystem$Provider
    implements _i5.Provider<_i10.GlobalCounterSystem> {
  _GlobalCounterSystem$Provider(
    this._steppedCalculator$Provider,
    this._globalCounterComponent$Provider,
    this._globalCounterIncrementedEvent$Provider,
  );

  final _SteppedCalculator$Provider _steppedCalculator$Provider;

  final _GlobalCounterComponent$Provider _globalCounterComponent$Provider;

  final _GlobalCounterIncrementedEvent$Provider
  _globalCounterIncrementedEvent$Provider;

  late final _i10.GlobalCounterSystem _singleton = _create();

  _i10.GlobalCounterSystem _create() => _i10.GlobalCounterSystem(
    _steppedCalculator$Provider.get(),
    _globalCounterComponent$Provider.get(),
    _globalCounterIncrementedEvent$Provider.get(),
  );

  @override
  _i10.GlobalCounterSystem get() => _singleton;
}

class _GlobalCounterViewModel$Provider
    implements _i5.Provider<_i11.GlobalCounterViewModel> {
  const _GlobalCounterViewModel$Provider(this._globalCounterComponent$Provider);

  final _GlobalCounterComponent$Provider _globalCounterComponent$Provider;

  @override
  _i11.GlobalCounterViewModel get() =>
      _i11.GlobalCounterViewModel(_globalCounterComponent$Provider.get());
}

class _HomeScreenFactory$Factory implements _i12.HomeScreenFactory {
  const _HomeScreenFactory$Factory(
    this._steppedCounterFactory$Provider,
    this._viewModelFactoryOfHomeScreenViewModel$Provider,
    this._globalCounterFactory$Provider,
  );

  final _SteppedCounterFactory$Provider _steppedCounterFactory$Provider;

  final _ViewModelFactoryOfHomeScreenViewModel$Provider
  _viewModelFactoryOfHomeScreenViewModel$Provider;

  final _GlobalCounterFactory$Provider _globalCounterFactory$Provider;

  @override
  _i12.HomeScreen create({_i4.Key? key}) => _i12.HomeScreen(
    key: key,
    steppedCounterFactory: _steppedCounterFactory$Provider.get(),
    viewModelFactory: _viewModelFactoryOfHomeScreenViewModel$Provider.get(),
    counterFactory: _globalCounterFactory$Provider.get(),
  );
}

class _HomeScreenFactory$Provider
    implements _i5.Provider<_i12.HomeScreenFactory> {
  _HomeScreenFactory$Provider(
    this._steppedCounterFactory$Provider,
    this._viewModelFactoryOfHomeScreenViewModel$Provider,
    this._globalCounterFactory$Provider,
  );

  final _SteppedCounterFactory$Provider _steppedCounterFactory$Provider;

  final _ViewModelFactoryOfHomeScreenViewModel$Provider
  _viewModelFactoryOfHomeScreenViewModel$Provider;

  final _GlobalCounterFactory$Provider _globalCounterFactory$Provider;

  late final _i12.HomeScreenFactory _factory = _HomeScreenFactory$Factory(
    _steppedCounterFactory$Provider,
    _viewModelFactoryOfHomeScreenViewModel$Provider,
    _globalCounterFactory$Provider,
  );

  @override
  _i12.HomeScreenFactory get() => _factory;
}

class _HomeScreenViewModel$Provider
    implements _i5.Provider<_i13.HomeScreenViewModel> {
  const _HomeScreenViewModel$Provider();

  @override
  _i13.HomeScreenViewModel get() => _i13.HomeScreenViewModel();
}

class _SetOfECSFeature$Provider implements _i5.Provider<Set<_i6.ECSFeature>> {
  _SetOfECSFeature$Provider(this._globalCounterFeature$Provider, this._module);

  final _GlobalCounterFeature$Provider _globalCounterFeature$Provider;

  final _i2.EcsModule _module;

  late final Set<_i6.ECSFeature> _singleton = _create();

  Set<_i6.ECSFeature> _create() =>
      _module.provideEcsFeatures(_globalCounterFeature$Provider.get());

  @override
  Set<_i6.ECSFeature> get() => _singleton;
}

class _SteppedCalculator$Provider
    implements _i5.Provider<_i14.SteppedCalculator> {
  _SteppedCalculator$Provider();

  late final _i14.SteppedCalculator _singleton = _create();

  _i14.SteppedCalculator _create() => _i14.SteppedCalculator();

  @override
  _i14.SteppedCalculator get() => _singleton;
}

class _SteppedCounterFactory$Factory implements _i15.SteppedCounterFactory {
  const _SteppedCounterFactory$Factory(
    this._viewModelFactoryOfSteppedCounterViewModel$Provider,
  );

  final _ViewModelFactoryOfSteppedCounterViewModel$Provider
  _viewModelFactoryOfSteppedCounterViewModel$Provider;

  @override
  _i15.SteppedCounter create({
    _i4.Key? key,
    required int seed,
    required int step,
  }) => _i15.SteppedCounter(
    key: key,
    seed: seed,
    step: step,
    viewModelFactory: _viewModelFactoryOfSteppedCounterViewModel$Provider.get(),
  );
}

class _SteppedCounterFactory$Provider
    implements _i5.Provider<_i15.SteppedCounterFactory> {
  _SteppedCounterFactory$Provider(
    this._viewModelFactoryOfSteppedCounterViewModel$Provider,
  );

  final _ViewModelFactoryOfSteppedCounterViewModel$Provider
  _viewModelFactoryOfSteppedCounterViewModel$Provider;

  late final _i15.SteppedCounterFactory _factory =
      _SteppedCounterFactory$Factory(
        _viewModelFactoryOfSteppedCounterViewModel$Provider,
      );

  @override
  _i15.SteppedCounterFactory get() => _factory;
}

class _SteppedCounterViewModel$Provider
    implements _i5.Provider<_i16.SteppedCounterViewModel> {
  const _SteppedCounterViewModel$Provider(
    this._steppedCalculator$Provider,
    this._globalCounterIncrementedEvent$Provider,
  );

  final _SteppedCalculator$Provider _steppedCalculator$Provider;

  final _GlobalCounterIncrementedEvent$Provider
  _globalCounterIncrementedEvent$Provider;

  @override
  _i16.SteppedCounterViewModel get() => _i16.SteppedCounterViewModel(
    _steppedCalculator$Provider.get(),
    _globalCounterIncrementedEvent$Provider.get(),
  );
}

class _ViewModelFactoryOfGlobalCounterViewModel$Provider
    implements
        _i5.Provider<_i17.ViewModelFactory<_i11.GlobalCounterViewModel>> {
  const _ViewModelFactoryOfGlobalCounterViewModel$Provider(
    this._globalCounterViewModel$Provider,
  );

  final _GlobalCounterViewModel$Provider _globalCounterViewModel$Provider;

  @override
  _i17.ViewModelFactory<_i11.GlobalCounterViewModel> get() =>
      ({
        required _i17.ViewModelWidgetBuilder<_i11.GlobalCounterViewModel>
        builder,
        _i18.Widget? child,
        _i17.ViewModelErrorBuilder? error,
        _i17.ViewModelInitializer<_i11.GlobalCounterViewModel>? init,
        _i4.Key? key,
        _i18.Widget? loading,
      }) => _i17.ViewModelBuilder<_i11.GlobalCounterViewModel>(
        key: key,
        viewModelProvider: _globalCounterViewModel$Provider,
        init: init,
        loading: loading,
        error: error,
        builder: builder,
        child: child,
      );
}

class _ViewModelFactoryOfHomeScreenViewModel$Provider
    implements _i5.Provider<_i17.ViewModelFactory<_i13.HomeScreenViewModel>> {
  const _ViewModelFactoryOfHomeScreenViewModel$Provider(
    this._homeScreenViewModel$Provider,
  );

  final _HomeScreenViewModel$Provider _homeScreenViewModel$Provider;

  @override
  _i17.ViewModelFactory<_i13.HomeScreenViewModel> get() =>
      ({
        required _i17.ViewModelWidgetBuilder<_i13.HomeScreenViewModel> builder,
        _i18.Widget? child,
        _i17.ViewModelErrorBuilder? error,
        _i17.ViewModelInitializer<_i13.HomeScreenViewModel>? init,
        _i4.Key? key,
        _i18.Widget? loading,
      }) => _i17.ViewModelBuilder<_i13.HomeScreenViewModel>(
        key: key,
        viewModelProvider: _homeScreenViewModel$Provider,
        init: init,
        loading: loading,
        error: error,
        builder: builder,
        child: child,
      );
}

class _ViewModelFactoryOfSteppedCounterViewModel$Provider
    implements
        _i5.Provider<_i17.ViewModelFactory<_i16.SteppedCounterViewModel>> {
  const _ViewModelFactoryOfSteppedCounterViewModel$Provider(
    this._steppedCounterViewModel$Provider,
  );

  final _SteppedCounterViewModel$Provider _steppedCounterViewModel$Provider;

  @override
  _i17.ViewModelFactory<_i16.SteppedCounterViewModel> get() =>
      ({
        required _i17.ViewModelWidgetBuilder<_i16.SteppedCounterViewModel>
        builder,
        _i18.Widget? child,
        _i17.ViewModelErrorBuilder? error,
        _i17.ViewModelInitializer<_i16.SteppedCounterViewModel>? init,
        _i4.Key? key,
        _i18.Widget? loading,
      }) => _i17.ViewModelBuilder<_i16.SteppedCounterViewModel>(
        key: key,
        viewModelProvider: _steppedCounterViewModel$Provider,
        init: init,
        loading: loading,
        error: error,
        builder: builder,
        child: child,
      );
}
