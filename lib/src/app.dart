// lib/src/app.dart

import 'package:flutter/material.dart';
import 'package:flutter_event_component_system/flutter_event_component_system.dart';
import 'package:flutter_mvvm_inject/src/home_screen.dart';
import 'package:inject_annotation/inject_annotation.dart';

@assistedFactory
abstract class AppFactory {
  App create({Key? key});
}

class App extends StatelessWidget {
  @assistedInject
  const App({
    @assisted super.key,
    required HomeScreenFactory homeScreenFactory,
    required Set<ECSFeature> ecsFeatures,
  }) : _homeScreenFactory = homeScreenFactory,
       _ecsFeatures = ecsFeatures;

  final HomeScreenFactory _homeScreenFactory;
  final Set<ECSFeature> _ecsFeatures;

  @override
  Widget build(BuildContext context) {
    return ECSScope(
      name: "Flutter Inject MVVM with Flutter ECS",
      features: _ecsFeatures,
      child: MaterialApp(
        title: 'Flutter Inject MVVM',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
        ),
        home: _homeScreenFactory.create(),
      ),
    );
  }
}
