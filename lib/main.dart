// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_mvvm_inject/src/app.dart';
import 'package:inject_annotation/inject_annotation.dart';

import 'main.inject.dart' as g;

void main() {
  runApp(AppComponent.create().appFactory.create());
}

@component
abstract class AppComponent {
  static const create = g.AppComponent$Component.create;

  @inject
  AppFactory get appFactory;
}
