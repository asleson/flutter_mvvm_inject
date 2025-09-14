// lib/main.dart

import 'package:flutter/material.dart';

import 'src/injector.dart';

void main() {
  runApp(injector.appFactory.create());
}
