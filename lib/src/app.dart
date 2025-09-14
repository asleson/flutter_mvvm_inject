// lib/src/app.dart

import 'package:flutter/material.dart';
import 'package:flutter_mvvm_inject/src/home_screen.dart';
import 'package:inject_annotation/inject_annotation.dart';

@assistedFactory
abstract class AppFactory {
  App create({Key? key});
}

class App extends StatelessWidget {
  @assistedInject
  const App({@assisted super.key, required HomeScreenFactory homeScreenFactory})
    : _homeScreenFactory = homeScreenFactory;

  final HomeScreenFactory _homeScreenFactory;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Inject MVVM',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
      ),
      home: _homeScreenFactory.create(),
    );
  }
}
