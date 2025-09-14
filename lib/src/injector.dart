// lib/src/injector.dart

import 'package:flutter_mvvm_inject/src/app.dart';
import 'package:inject_annotation/inject_annotation.dart';

import 'injector.inject.dart' as g;

final injector = Injector.create();

@component
abstract class Injector {
  // Add a static factory method that references the generated code
  static const create = g.Injector$Component.create;

  @inject
  AppFactory get appFactory;
}
