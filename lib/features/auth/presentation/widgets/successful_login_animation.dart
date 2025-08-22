import 'package:flutter/material.dart';

class SuccessfulLoginAnimation extends StatelessWidget {
  final bool isVisible;
  final VoidCallback? onAnimationComplete;

  const SuccessfulLoginAnimation({
    super.key,
    required this.isVisible,
    this.onAnimationComplete,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isVisible,
      child: AnimatedOpacity(
        opacity: isVisible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 350),
        onEnd: () {
          if (isVisible) {
            onAnimationComplete?.call();
          }
        },
      ),
    );
  }
}
