// ignore_for_file: implementation_imports
// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/src/foundation/key.dart' as _i16;
import 'package:flutter/widgets.dart' as _i14;
import 'package:flutter_event_component_system/src/ecs_base.dart' as _i19;
import 'package:inject_annotation/inject_annotation.dart' as _i4;
import 'package:inject_flutter/inject_flutter.dart' as _i13;
import 'package:inject_flutter/src/view_model_factory.dart' as _i12;

import 'main.dart' as _i1;
import 'src/app.dart' as _i3;
import 'src/global_counter.dart' as _i17;
import 'src/global_counter_feature/global_counter_component.dart' as _i5;
import 'src/global_counter_feature/global_counter_feature.dart' as _i2;
import 'src/global_counter_feature/global_counter_incremented_event.dart'
    as _i7;
import 'src/global_counter_feature/global_counter_system.dart' as _i8;
import 'src/global_counter_view_model.dart' as _i11;
import 'src/home_screen.dart' as _i18;
import 'src/home_screen_view_model.dart' as _i10;
import 'src/stepped_calculator.dart' as _i6;
import 'src/stepped_counter.dart' as _i15;
import 'src/stepped_counter_view_model.dart' as _i9;

class AppComponent$Component implements _i1.AppComponent {
  factory AppComponent$Component.create({_i2.EcsModule? ecsModule}) =>
      AppComponent$Component._(ecsModule ?? _i2.EcsModule());

  AppComponent$Component._(_i2.EcsModule ecsModule) {
    final globalCounterComponent$Provider = _GlobalCounterComponent$Provider();
    final steppedCalculator$Provider = _SteppedCalculator$Provider();
    final globalCounterIncrementedEvent$Provider =
        _GlobalCounterIncrementedEvent$Provider();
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
    final steppedCounterViewModel$Provider = _SteppedCounterViewModel$Provider(
      steppedCalculator$Provider,
      globalCounterIncrementedEvent$Provider,
    );
    final homeScreenViewModel$Provider = _HomeScreenViewModel$Provider();
    final globalCounterViewModel$Provider =
        _GlobalCounterViewModel$Provider(globalCounterComponent$Provider);
    final viewModelFactorySteppedCounterViewModel$Provider =
        _ViewModelFactorySteppedCounterViewModel$Provider(
            steppedCounterViewModel$Provider);
    final steppedCounterFactory$Provider = _SteppedCounterFactory$Provider(
        viewModelFactorySteppedCounterViewModel$Provider);
    final viewModelFactoryHomeScreenViewModel$Provider =
        _ViewModelFactoryHomeScreenViewModel$Provider(
            homeScreenViewModel$Provider);
    final viewModelFactoryGlobalCounterViewModel$Provider =
        _ViewModelFactoryGlobalCounterViewModel$Provider(
            globalCounterViewModel$Provider);
    final globalCounterFactory$Provider = _GlobalCounterFactory$Provider(
        viewModelFactoryGlobalCounterViewModel$Provider);
    final homeScreenFactory$Provider = _HomeScreenFactory$Provider(
      steppedCounterFactory$Provider,
      viewModelFactoryHomeScreenViewModel$Provider,
      globalCounterFactory$Provider,
    );
    final setECSFeature$Provider = _SetECSFeature$Provider(
      globalCounterFeature$Provider,
      ecsModule,
    );
    final eCSManager$Provider = _ECSManager$Provider(
      setECSFeature$Provider,
      ecsModule,
    );
    _appFactory$Provider = _AppFactory$Provider(
      homeScreenFactory$Provider,
      setECSFeature$Provider,
      eCSManager$Provider,
    );
  }

  late final _AppFactory$Provider _appFactory$Provider;

  @override
  _i3.AppFactory get appFactory => _appFactory$Provider.get();
}

class _GlobalCounterComponent$Provider
    implements _i4.Provider<_i5.GlobalCounterComponent> {
  _GlobalCounterComponent$Provider();

  _i5.GlobalCounterComponent? _singleton;

  @override
  _i5.GlobalCounterComponent get() =>
      _singleton ??= _i5.GlobalCounterComponent();
}

class _SteppedCalculator$Provider
    implements _i4.Provider<_i6.SteppedCalculator> {
  _SteppedCalculator$Provider();

  _i6.SteppedCalculator? _singleton;

  @override
  _i6.SteppedCalculator get() => _singleton ??= _i6.SteppedCalculator();
}

class _GlobalCounterIncrementedEvent$Provider
    implements _i4.Provider<_i7.GlobalCounterIncrementedEvent> {
  _GlobalCounterIncrementedEvent$Provider();

  _i7.GlobalCounterIncrementedEvent? _singleton;

  @override
  _i7.GlobalCounterIncrementedEvent get() =>
      _singleton ??= _i7.GlobalCounterIncrementedEvent();
}

class _GlobalCounterSystem$Provider
    implements _i4.Provider<_i8.GlobalCounterSystem> {
  _GlobalCounterSystem$Provider(
    this._steppedCalculator$Provider,
    this._globalCounterComponent$Provider,
    this._globalCounterIncrementedEvent$Provider,
  );

  final _SteppedCalculator$Provider _steppedCalculator$Provider;

  final _GlobalCounterComponent$Provider _globalCounterComponent$Provider;

  final _GlobalCounterIncrementedEvent$Provider
      _globalCounterIncrementedEvent$Provider;

  _i8.GlobalCounterSystem? _singleton;

  @override
  _i8.GlobalCounterSystem get() => _singleton ??= _i8.GlobalCounterSystem(
        _steppedCalculator$Provider.get(),
        _globalCounterComponent$Provider.get(),
        _globalCounterIncrementedEvent$Provider.get(),
      );
}

class _GlobalCounterFeature$Provider
    implements _i4.Provider<_i2.GlobalCounterFeature> {
  _GlobalCounterFeature$Provider(
    this._globalCounterComponent$Provider,
    this._globalCounterSystem$Provider,
    this._globalCounterIncrementedEvent$Provider,
  );

  final _GlobalCounterComponent$Provider _globalCounterComponent$Provider;

  final _GlobalCounterSystem$Provider _globalCounterSystem$Provider;

  final _GlobalCounterIncrementedEvent$Provider
      _globalCounterIncrementedEvent$Provider;

  _i2.GlobalCounterFeature? _singleton;

  @override
  _i2.GlobalCounterFeature get() => _singleton ??= _i2.GlobalCounterFeature(
        globalCounterComponent: _globalCounterComponent$Provider.get(),
        globalCounterSystem: _globalCounterSystem$Provider.get(),
        globalCounterIncrementedEvent:
            _globalCounterIncrementedEvent$Provider.get(),
      );
}

class _SteppedCounterViewModel$Provider
    implements _i4.Provider<_i9.SteppedCounterViewModel> {
  const _SteppedCounterViewModel$Provider(
    this._steppedCalculator$Provider,
    this._globalCounterIncrementedEvent$Provider,
  );

  final _SteppedCalculator$Provider _steppedCalculator$Provider;

  final _GlobalCounterIncrementedEvent$Provider
      _globalCounterIncrementedEvent$Provider;

  @override
  _i9.SteppedCounterViewModel get() => _i9.SteppedCounterViewModel(
        _steppedCalculator$Provider.get(),
        _globalCounterIncrementedEvent$Provider.get(),
      );
}

class _HomeScreenViewModel$Provider
    implements _i4.Provider<_i10.HomeScreenViewModel> {
  const _HomeScreenViewModel$Provider();

  @override
  _i10.HomeScreenViewModel get() => _i10.HomeScreenViewModel();
}

class _GlobalCounterViewModel$Provider
    implements _i4.Provider<_i11.GlobalCounterViewModel> {
  const _GlobalCounterViewModel$Provider(this._globalCounterComponent$Provider);

  final _GlobalCounterComponent$Provider _globalCounterComponent$Provider;

  @override
  _i11.GlobalCounterViewModel get() =>
      _i11.GlobalCounterViewModel(_globalCounterComponent$Provider.get());
}

class _ViewModelFactorySteppedCounterViewModel$Provider
    implements
        _i4.Provider<_i12.ViewModelFactory<_i9.SteppedCounterViewModel>> {
  _ViewModelFactorySteppedCounterViewModel$Provider(
      this._steppedCounterViewModel$Provider);

  final _SteppedCounterViewModel$Provider _steppedCounterViewModel$Provider;

  _i13.ViewModelBuilder<_i9.SteppedCounterViewModel> _factory({
    _i14.Key? key,
    _i13.ViewModelInitializer<_i9.SteppedCounterViewModel>? init,
    required _i13.ViewModelWidgetBuilder<_i9.SteppedCounterViewModel> builder,
    _i14.Widget? child,
  }) =>
      _i13.ViewModelBuilder<_i9.SteppedCounterViewModel>(
        key: key,
        viewModelProvider: _steppedCounterViewModel$Provider,
        init: init,
        builder: builder,
        child: child,
      );

  @override
  _i12.ViewModelFactory<_i9.SteppedCounterViewModel> get() => _factory;
}

class _SteppedCounterFactory$Provider
    implements _i4.Provider<_i15.SteppedCounterFactory> {
  _SteppedCounterFactory$Provider(
      this._viewModelFactorySteppedCounterViewModel$Provider);

  final _ViewModelFactorySteppedCounterViewModel$Provider
      _viewModelFactorySteppedCounterViewModel$Provider;

  late final _i15.SteppedCounterFactory _factory =
      _SteppedCounterFactory$Factory(
          _viewModelFactorySteppedCounterViewModel$Provider);

  @override
  _i15.SteppedCounterFactory get() => _factory;
}

class _SteppedCounterFactory$Factory implements _i15.SteppedCounterFactory {
  const _SteppedCounterFactory$Factory(
      this._viewModelFactorySteppedCounterViewModel$Provider);

  final _ViewModelFactorySteppedCounterViewModel$Provider
      _viewModelFactorySteppedCounterViewModel$Provider;

  @override
  _i15.SteppedCounter create({
    _i16.Key? key,
    required int seed,
    required int step,
  }) =>
      _i15.SteppedCounter(
        key: key,
        seed: seed,
        step: step,
        viewModelFactory:
            _viewModelFactorySteppedCounterViewModel$Provider.get(),
      );
}

class _ViewModelFactoryHomeScreenViewModel$Provider
    implements _i4.Provider<_i12.ViewModelFactory<_i10.HomeScreenViewModel>> {
  _ViewModelFactoryHomeScreenViewModel$Provider(
      this._homeScreenViewModel$Provider);

  final _HomeScreenViewModel$Provider _homeScreenViewModel$Provider;

  _i13.ViewModelBuilder<_i10.HomeScreenViewModel> _factory({
    _i14.Key? key,
    _i13.ViewModelInitializer<_i10.HomeScreenViewModel>? init,
    required _i13.ViewModelWidgetBuilder<_i10.HomeScreenViewModel> builder,
    _i14.Widget? child,
  }) =>
      _i13.ViewModelBuilder<_i10.HomeScreenViewModel>(
        key: key,
        viewModelProvider: _homeScreenViewModel$Provider,
        init: init,
        builder: builder,
        child: child,
      );

  @override
  _i12.ViewModelFactory<_i10.HomeScreenViewModel> get() => _factory;
}

class _ViewModelFactoryGlobalCounterViewModel$Provider
    implements
        _i4.Provider<_i12.ViewModelFactory<_i11.GlobalCounterViewModel>> {
  _ViewModelFactoryGlobalCounterViewModel$Provider(
      this._globalCounterViewModel$Provider);

  final _GlobalCounterViewModel$Provider _globalCounterViewModel$Provider;

  _i13.ViewModelBuilder<_i11.GlobalCounterViewModel> _factory({
    _i14.Key? key,
    _i13.ViewModelInitializer<_i11.GlobalCounterViewModel>? init,
    required _i13.ViewModelWidgetBuilder<_i11.GlobalCounterViewModel> builder,
    _i14.Widget? child,
  }) =>
      _i13.ViewModelBuilder<_i11.GlobalCounterViewModel>(
        key: key,
        viewModelProvider: _globalCounterViewModel$Provider,
        init: init,
        builder: builder,
        child: child,
      );

  @override
  _i12.ViewModelFactory<_i11.GlobalCounterViewModel> get() => _factory;
}

class _GlobalCounterFactory$Provider
    implements _i4.Provider<_i17.GlobalCounterFactory> {
  _GlobalCounterFactory$Provider(
      this._viewModelFactoryGlobalCounterViewModel$Provider);

  final _ViewModelFactoryGlobalCounterViewModel$Provider
      _viewModelFactoryGlobalCounterViewModel$Provider;

  late final _i17.GlobalCounterFactory _factory = _GlobalCounterFactory$Factory(
      _viewModelFactoryGlobalCounterViewModel$Provider);

  @override
  _i17.GlobalCounterFactory get() => _factory;
}

class _GlobalCounterFactory$Factory implements _i17.GlobalCounterFactory {
  const _GlobalCounterFactory$Factory(
      this._viewModelFactoryGlobalCounterViewModel$Provider);

  final _ViewModelFactoryGlobalCounterViewModel$Provider
      _viewModelFactoryGlobalCounterViewModel$Provider;

  @override
  _i17.GlobalCounter create({_i16.Key? key}) => _i17.GlobalCounter(
        key: key,
        viewModelFactory:
            _viewModelFactoryGlobalCounterViewModel$Provider.get(),
      );
}

class _HomeScreenFactory$Provider
    implements _i4.Provider<_i18.HomeScreenFactory> {
  _HomeScreenFactory$Provider(
    this._steppedCounterFactory$Provider,
    this._viewModelFactoryHomeScreenViewModel$Provider,
    this._globalCounterFactory$Provider,
  );

  final _SteppedCounterFactory$Provider _steppedCounterFactory$Provider;

  final _ViewModelFactoryHomeScreenViewModel$Provider
      _viewModelFactoryHomeScreenViewModel$Provider;

  final _GlobalCounterFactory$Provider _globalCounterFactory$Provider;

  late final _i18.HomeScreenFactory _factory = _HomeScreenFactory$Factory(
    _steppedCounterFactory$Provider,
    _viewModelFactoryHomeScreenViewModel$Provider,
    _globalCounterFactory$Provider,
  );

  @override
  _i18.HomeScreenFactory get() => _factory;
}

class _HomeScreenFactory$Factory implements _i18.HomeScreenFactory {
  const _HomeScreenFactory$Factory(
    this._steppedCounterFactory$Provider,
    this._viewModelFactoryHomeScreenViewModel$Provider,
    this._globalCounterFactory$Provider,
  );

  final _SteppedCounterFactory$Provider _steppedCounterFactory$Provider;

  final _ViewModelFactoryHomeScreenViewModel$Provider
      _viewModelFactoryHomeScreenViewModel$Provider;

  final _GlobalCounterFactory$Provider _globalCounterFactory$Provider;

  @override
  _i18.HomeScreen create({_i16.Key? key}) => _i18.HomeScreen(
        key: key,
        steppedCounterFactory: _steppedCounterFactory$Provider.get(),
        viewModelFactory: _viewModelFactoryHomeScreenViewModel$Provider.get(),
        counterFactory: _globalCounterFactory$Provider.get(),
      );
}

class _SetECSFeature$Provider implements _i4.Provider<Set<_i19.ECSFeature>> {
  _SetECSFeature$Provider(
    this._globalCounterFeature$Provider,
    this._module,
  );

  final _GlobalCounterFeature$Provider _globalCounterFeature$Provider;

  final _i2.EcsModule _module;

  Set<_i19.ECSFeature>? _singleton;

  @override
  Set<_i19.ECSFeature> get() => _singleton ??=
      _module.provideEcsFeatures(_globalCounterFeature$Provider.get());
}

class _ECSManager$Provider implements _i4.Provider<_i19.ECSManager> {
  _ECSManager$Provider(
    this._setECSFeature$Provider,
    this._module,
  );

  final _SetECSFeature$Provider _setECSFeature$Provider;

  final _i2.EcsModule _module;

  _i19.ECSManager? _singleton;

  @override
  _i19.ECSManager get() =>
      _singleton ??= _module.provideEcsManager(_setECSFeature$Provider.get());
}

class _AppFactory$Provider implements _i4.Provider<_i3.AppFactory> {
  _AppFactory$Provider(
    this._homeScreenFactory$Provider,
    this._setECSFeature$Provider,
    this._eCSManager$Provider,
  );

  final _HomeScreenFactory$Provider _homeScreenFactory$Provider;

  final _SetECSFeature$Provider _setECSFeature$Provider;

  final _ECSManager$Provider _eCSManager$Provider;

  late final _i3.AppFactory _factory = _AppFactory$Factory(
    _homeScreenFactory$Provider,
    _setECSFeature$Provider,
    _eCSManager$Provider,
  );

  @override
  _i3.AppFactory get() => _factory;
}

class _AppFactory$Factory implements _i3.AppFactory {
  const _AppFactory$Factory(
    this._homeScreenFactory$Provider,
    this._setECSFeature$Provider,
    this._eCSManager$Provider,
  );

  final _HomeScreenFactory$Provider _homeScreenFactory$Provider;

  final _SetECSFeature$Provider _setECSFeature$Provider;

  final _ECSManager$Provider _eCSManager$Provider;

  @override
  _i3.App create({_i16.Key? key}) => _i3.App(
        key: key,
        homeScreenFactory: _homeScreenFactory$Provider.get(),
        ecsFeatures: _setECSFeature$Provider.get(),
        ecsManager: _eCSManager$Provider.get(),
      );
}
