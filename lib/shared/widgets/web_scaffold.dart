import 'package:flutter/material.dart';
import 'package:sibena_web/shared/widgets/sidebar.dart';

class WebScaffold extends StatelessWidget {
  final Widget child;

  const WebScaffold({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Row(
        children: [
          const Sidebar(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
