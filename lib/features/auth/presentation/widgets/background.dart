import 'package:flutter/material.dart';
import 'package:mini_mall_frontend/core/ui/extensions.dart';

class Background extends StatelessWidget {
  const Background({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [context.colors.secondary, context.colors.textOnPrimary],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          transform: GradientRotation(1.3),
        ),
      ),
    );
  }
}
