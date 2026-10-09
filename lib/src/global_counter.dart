import 'package:flutter/material.dart';
import 'package:flutter_event_component_system/flutter_event_component_system.dart';
import 'package:inject_annotation/inject_annotation.dart';
import 'package:inject_flutter/inject_flutter.dart';

import 'global_counter_view_model.dart';

@assistedFactory
abstract class GlobalCounterFactory {
  GlobalCounter create({Key? key});
}

class GlobalCounter extends StatelessWidget {
  @assistedInject
  const GlobalCounter({
    @assisted super.key,
    required GlobalCounterDisplayFactory globalCounterDisplayFactory,
  }) : _globalCounterDisplayFactory = globalCounterDisplayFactory;

  final GlobalCounterDisplayFactory _globalCounterDisplayFactory;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text('Sum of all counter values:'),
          _globalCounterDisplayFactory.create(),
        ],
      ),
    );
  }
}

@assistedFactory
abstract class GlobalCounterDisplayFactory {
  GlobalCounterDisplay create({Key? key});
}

class GlobalCounterDisplay extends ECSWidget {
  @assistedInject
  const GlobalCounterDisplay({
    @assisted super.key,
    required ViewModelFactory<GlobalCounterViewModel> viewModelFactory,
  }) : _viewModelFactory = viewModelFactory;

  final ViewModelFactory<GlobalCounterViewModel> _viewModelFactory;

  @override
  Widget build(BuildContext context, ECSContext ecs) {
    return _viewModelFactory(
      init: (viewModel) => viewModel.initialize(ecs),
      builder: (context, viewModel, _) {
        return Text(
          '${viewModel.globalCounterValue}',
          style: Theme.of(context).textTheme.headlineMedium,
        );
      },
    );
  }
}
