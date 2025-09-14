// lib/src/home_screen_view_model.dart

import 'package:flutter/material.dart';
import 'package:inject_annotation/inject_annotation.dart';

@inject
class HomeScreenViewModel extends ChangeNotifier {
  final _scrollController = ScrollController();

  ScrollController get scrollController => _scrollController;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
