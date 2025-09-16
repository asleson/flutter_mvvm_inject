// ignore_for_file: implementation_imports
// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/src/foundation/key.dart' as _i11;
import 'package:flutter/widgets.dart' as _i9;
import 'package:inject_annotation/inject_annotation.dart' as _i3;
import 'package:inject_flutter/inject_flutter.dart' as _i8;
import 'package:inject_flutter/src/view_model_factory.dart' as _i7;

import 'main.dart' as _i1;
import 'src/app.dart' as _i2;
import 'src/home_screen.dart' as _i12;
import 'src/home_screen_view_model.dart' as _i6;
import 'src/stepped_calculator.dart' as _i4;
import 'src/stepped_counter.dart' as _i10;
import 'src/stepped_counter_view_model.dart' as _i5;

class AppComponent$Component implements _i1.AppComponent {
  factory AppComponent$Component.create() => AppComponent$Component._();

  AppComponent$Component._() {
    final steppedCalculator$Provider = _SteppedCalculator$Provider();
    final steppedCounterViewModel$Provider =
        _SteppedCounterViewModel$Provider(steppedCalculator$Provider);
    final homeScreenViewModel$Provider = _HomeScreenViewModel$Provider();
    final viewModelFactorySteppedCounterViewModel$Provider =
        _ViewModelFactorySteppedCounterViewModel$Provider(
            steppedCounterViewModel$Provider);
    final steppedCounterFactory$Provider = _SteppedCounterFactory$Provider(
        viewModelFactorySteppedCounterViewModel$Provider);
    final viewModelFactoryHomeScreenViewModel$Provider =
        _ViewModelFactoryHomeScreenViewModel$Provider(
            homeScreenViewModel$Provider);
    final homeScreenFactory$Provider = _HomeScreenFactory$Provider(
      steppedCounterFactory$Provider,
      viewModelFactoryHomeScreenViewModel$Provider,
    );
    _appFactory$Provider = _AppFactory$Provider(homeScreenFactory$Provider);
  }

  late final _AppFactory$Provider _appFactory$Provider;

  @override
  _i2.AppFactory get appFactory => _appFactory$Provider.get();
}

class _SteppedCalculator$Provider
    implements _i3.Provider<_i4.SteppedCalculator> {
  _SteppedCalculator$Provider();

  _i4.SteppedCalculator? _singleton;

  @override
  _i4.SteppedCalculator get() => _singleton ??= _i4.SteppedCalculator();
}

class _SteppedCounterViewModel$Provider
    implements _i3.Provider<_i5.SteppedCounterViewModel> {
  const _SteppedCounterViewModel$Provider(this._steppedCalculator$Provider);

  final _SteppedCalculator$Provider _steppedCalculator$Provider;

  @override
  _i5.SteppedCounterViewModel get() => _i5.SteppedCounterViewModel(
      steppedCalculator: _steppedCalculator$Provider.get());
}

class _HomeScreenViewModel$Provider
    implements _i3.Provider<_i6.HomeScreenViewModel> {
  const _HomeScreenViewModel$Provider();

  @override
  _i6.HomeScreenViewModel get() => _i6.HomeScreenViewModel();
}

class _ViewModelFactorySteppedCounterViewModel$Provider
    implements _i3.Provider<_i7.ViewModelFactory<_i5.SteppedCounterViewModel>> {
  _ViewModelFactorySteppedCounterViewModel$Provider(
      this._steppedCounterViewModel$Provider);

  final _SteppedCounterViewModel$Provider _steppedCounterViewModel$Provider;

  _i8.ViewModelBuilder<_i5.SteppedCounterViewModel> _factory({
    _i9.Key? key,
    _i8.ViewModelInitializer<_i5.SteppedCounterViewModel>? init,
    required _i8.ViewModelWidgetBuilder<_i5.SteppedCounterViewModel> builder,
    _i9.Widget? child,
  }) =>
      _i8.ViewModelBuilder<_i5.SteppedCounterViewModel>(
        key: key,
        viewModelProvider: _steppedCounterViewModel$Provider,
        init: init,
        builder: builder,
        child: child,
      );

  @override
  _i7.ViewModelFactory<_i5.SteppedCounterViewModel> get() => _factory;
}

class _SteppedCounterFactory$Provider
    implements _i3.Provider<_i10.SteppedCounterFactory> {
  _SteppedCounterFactory$Provider(
      this._viewModelFactorySteppedCounterViewModel$Provider);

  final _ViewModelFactorySteppedCounterViewModel$Provider
      _viewModelFactorySteppedCounterViewModel$Provider;

  late final _i10.SteppedCounterFactory _factory =
      _SteppedCounterFactory$Factory(
          _viewModelFactorySteppedCounterViewModel$Provider);

  @override
  _i10.SteppedCounterFactory get() => _factory;
}

class _SteppedCounterFactory$Factory implements _i10.SteppedCounterFactory {
  const _SteppedCounterFactory$Factory(
      this._viewModelFactorySteppedCounterViewModel$Provider);

  final _ViewModelFactorySteppedCounterViewModel$Provider
      _viewModelFactorySteppedCounterViewModel$Provider;

  @override
  _i10.SteppedCounter create({
    _i11.Key? key,
    required int seed,
    required int step,
  }) =>
      _i10.SteppedCounter(
        key: key,
        seed: seed,
        step: step,
        viewModelFactory:
            _viewModelFactorySteppedCounterViewModel$Provider.get(),
      );
}

class _ViewModelFactoryHomeScreenViewModel$Provider
    implements _i3.Provider<_i7.ViewModelFactory<_i6.HomeScreenViewModel>> {
  _ViewModelFactoryHomeScreenViewModel$Provider(
      this._homeScreenViewModel$Provider);

  final _HomeScreenViewModel$Provider _homeScreenViewModel$Provider;

  _i8.ViewModelBuilder<_i6.HomeScreenViewModel> _factory({
    _i9.Key? key,
    _i8.ViewModelInitializer<_i6.HomeScreenViewModel>? init,
    required _i8.ViewModelWidgetBuilder<_i6.HomeScreenViewModel> builder,
    _i9.Widget? child,
  }) =>
      _i8.ViewModelBuilder<_i6.HomeScreenViewModel>(
        key: key,
        viewModelProvider: _homeScreenViewModel$Provider,
        init: init,
        builder: builder,
        child: child,
      );

  @override
  _i7.ViewModelFactory<_i6.HomeScreenViewModel> get() => _factory;
}

class _HomeScreenFactory$Provider
    implements _i3.Provider<_i12.HomeScreenFactory> {
  _HomeScreenFactory$Provider(
    this._steppedCounterFactory$Provider,
    this._viewModelFactoryHomeScreenViewModel$Provider,
  );

  final _SteppedCounterFactory$Provider _steppedCounterFactory$Provider;

  final _ViewModelFactoryHomeScreenViewModel$Provider
      _viewModelFactoryHomeScreenViewModel$Provider;

  late final _i12.HomeScreenFactory _factory = _HomeScreenFactory$Factory(
    _steppedCounterFactory$Provider,
    _viewModelFactoryHomeScreenViewModel$Provider,
  );

  @override
  _i12.HomeScreenFactory get() => _factory;
}

class _HomeScreenFactory$Factory implements _i12.HomeScreenFactory {
  const _HomeScreenFactory$Factory(
    this._steppedCounterFactory$Provider,
    this._viewModelFactoryHomeScreenViewModel$Provider,
  );

  final _SteppedCounterFactory$Provider _steppedCounterFactory$Provider;

  final _ViewModelFactoryHomeScreenViewModel$Provider
      _viewModelFactoryHomeScreenViewModel$Provider;

  @override
  _i12.HomeScreen create({_i11.Key? key}) => _i12.HomeScreen(
        key: key,
        steppedCounterFactory: _steppedCounterFactory$Provider.get(),
        viewModelFactory: _viewModelFactoryHomeScreenViewModel$Provider.get(),
      );
}

class _AppFactory$Provider implements _i3.Provider<_i2.AppFactory> {
  _AppFactory$Provider(this._homeScreenFactory$Provider);

  final _HomeScreenFactory$Provider _homeScreenFactory$Provider;

  late final _i2.AppFactory _factory =
      _AppFactory$Factory(_homeScreenFactory$Provider);

  @override
  _i2.AppFactory get() => _factory;
}

class _AppFactory$Factory implements _i2.AppFactory {
  const _AppFactory$Factory(this._homeScreenFactory$Provider);

  final _HomeScreenFactory$Provider _homeScreenFactory$Provider;

  @override
  _i2.App create({_i11.Key? key}) => _i2.App(
        key: key,
        homeScreenFactory: _homeScreenFactory$Provider.get(),
      );
}
