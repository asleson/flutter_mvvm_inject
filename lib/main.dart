// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_mvvm_inject/src/app.dart';
import 'package:flutter_mvvm_inject/src/global_counter_feature/global_counter_feature.dart';
import 'package:inject_annotation/inject_annotation.dart';

import 'main.inject.dart' as g;

void main() {
  runApp(AppComponent.create().appFactory.create());
}

@Component([GlobalCounterModule])
abstract class AppComponent {
  static const create = g.AppComponent$Component.create;

  @inject
  AppFactory get appFactory;
}
