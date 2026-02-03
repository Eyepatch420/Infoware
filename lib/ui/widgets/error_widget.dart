import 'package:flutter/material.dart';

/// Responsibility: Simple reusable error display widget.
///
/// TODO: Add retry callbacks and styling customization.
class AppErrorWidget extends StatelessWidget {
  final String? message;

  const AppErrorWidget({Key? key, this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(message ?? 'An error occurred', textAlign: TextAlign.center),
    );
  }
}
