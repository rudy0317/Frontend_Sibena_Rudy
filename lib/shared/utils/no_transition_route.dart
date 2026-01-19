import 'package:flutter/material.dart';

class NoTransitionRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  NoTransitionRoute({required this.page})
      : super(
          pageBuilder: (_, __, ___) => page,
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
        );
}
