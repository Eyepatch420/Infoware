import 'package:flutter/material.dart';

/// Responsibility: Simple reusable loading indicator widget.
///
/// TODO: Enhance with size/color customization when implementing.
class LoadingWidget extends StatelessWidget {
  const LoadingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
