// lib/src/home_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_mvvm_inject/src/stepped_counter.dart';
import 'package:inject_annotation/inject_annotation.dart';
import 'package:inject_flutter/inject_flutter.dart';

import 'global_counter.dart';
import 'home_screen_view_model.dart';

@assistedFactory
abstract class HomeScreenFactory {
  HomeScreen create({Key? key});
}

class HomeScreen extends StatelessWidget {
  @assistedInject
  const HomeScreen({
    @assisted super.key,
    required SteppedCounterFactory steppedCounterFactory,
    required ViewModelFactory<HomeScreenViewModel> viewModelFactory,
    required GlobalCounterFactory counterFactory,
  }) : _steppedCounterFactory = steppedCounterFactory,
       _viewModelFactory = viewModelFactory,
       _globalCounterFactory = counterFactory;

  final SteppedCounterFactory _steppedCounterFactory;
  final ViewModelFactory<HomeScreenViewModel> _viewModelFactory;
  final GlobalCounterFactory _globalCounterFactory;

  @override
  Widget build(BuildContext context) {
    return _viewModelFactory(
      builder: (context, viewModel, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('MVVM with inject_flutter'),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              controller: viewModel.scrollController,
              child: Column(
                children: [
                  _steppedCounterFactory.create(seed: 0, step: 1),
                  _steppedCounterFactory.create(seed: 3, step: 5),
                  _steppedCounterFactory.create(seed: 7, step: 9),
                  _globalCounterFactory.create(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
