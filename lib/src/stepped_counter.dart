// lib/src/stepped_counter.dart

import 'package:flutter/material.dart';
import 'package:flutter_mvvm_inject/src/stepped_counter_view_model.dart';
import 'package:inject_annotation/inject_annotation.dart';
import 'package:inject_flutter/inject_flutter.dart';

@assistedFactory
abstract class SteppedCounterFactory {
  SteppedCounter create({Key? key, required int seed, required int step});
}

class SteppedCounter extends StatelessWidget {
  @assistedInject
  const SteppedCounter({
    @assisted super.key,
    @assisted required int seed,
    @assisted required int step,
    required ViewModelFactory<SteppedCounterViewModel> viewModelFactory,
  }) : _step = step,
       _seed = seed,
       _viewModelFactory = viewModelFactory;

  final int _seed;
  final int _step;
  final ViewModelFactory<SteppedCounterViewModel> _viewModelFactory;

  @override
  Widget build(BuildContext context) {
    return _viewModelFactory(
      init: (viewModel) {
        viewModel.initialize(seed: _seed, step: _step);
      },
      builder: (context, viewModel, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                '${viewModel.steppedValue}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            ElevatedButton(
              onPressed: viewModel.stepValue,
              child: Text(viewModel.buttonText),
            ),
          ],
        );
      },
    );
  }
}
