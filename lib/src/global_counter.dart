import 'package:flutter/material.dart';
import 'package:flutter_event_component_system/flutter_event_component_system.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_component.dart';
import 'package:inject_annotation/inject_annotation.dart';
import 'package:inject_flutter/inject_flutter.dart';

import 'global_counter_view_model.dart';

@assistedFactory
abstract class GlobalCounterFactory {
  GlobalCounter create({Key? key});
}

class GlobalCounter extends ECSWidget {
  @assistedInject
  const GlobalCounter({@assisted super.key, required this.viewModelFactory});

  final ViewModelFactory<GlobalCounterViewModel> viewModelFactory;

  @override
  Widget build(BuildContext context, ECSContext ecs) {
    final int globalCount = ecs.watch<GlobalCounterComponent>().value;

    return viewModelFactory(
      builder: (context, viewModel, _) {
        return Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('Sum of all counter values:'),
              Text(
                '$globalCount',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
        );
      },
    );
  }
}
