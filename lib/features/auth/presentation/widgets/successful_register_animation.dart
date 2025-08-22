import 'dart:math';

import 'package:flutter/material.dart';

class SuccessfulRegisterAnimation extends StatefulWidget {
  final VoidCallback? onAnimationComplete;

  const SuccessfulRegisterAnimation({super.key, this.onAnimationComplete});

  @override
  SuccessfulRegisterAnimationState createState() =>
      SuccessfulRegisterAnimationState();
}

class SuccessfulRegisterAnimationState
    extends State<SuccessfulRegisterAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800), // 动画总时长可以稍长一些
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onAnimationComplete?.call();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return SizedBox(
            width: 120,
            height: 120,
            child: CustomPaint(
              painter: SuccessRegisterPainter(
                progress: _animation.value,
                // 使用你的主题色，如果 context.colors 不存在，请替换为 Theme.of(context).primaryColor
                color: Theme.of(context).primaryColor,
              ),
            ),
          );
        },
      ),
    );
  }
}

class SuccessRegisterPainter extends CustomPainter {
  final double progress;
  final Color color;
  final Paint _paint;

  SuccessRegisterPainter({required this.progress, required this.color})
    : _paint = Paint()
        ..strokeWidth = 6.0
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // 动画分为两个阶段：
    // 1. 0.0 -> 0.6 : 绘制外层圆圈
    // 2. 0.6 -> 1.0 : 绘制并淡入用户图标

    // 阶段1：绘制圆圈
    double circleProgress = min(progress / 0.6, 1.0);
    double sweepAngle = 2 * pi * circleProgress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2, // 从顶部开始
      sweepAngle,
      false,
      _paint..color = color,
    );

    // 阶段2：绘制用户图标 (头部和身体)
    if (progress > 0.6) {
      // 计算图标出现的进度 (0.0 to 1.0)
      double iconProgress = (progress - 0.6) / 0.4;

      // 使用 iconProgress 来控制透明度，实现淡入效果
      _paint.color = color.withOpacity(iconProgress);

      // --- 绘制头部 ---
      final headRadius = radius * 0.25;
      final headCenter = Offset(center.dx, center.dy - radius * 0.15);
      canvas.drawCircle(headCenter, headRadius, _paint);

      // --- 绘制身体 ---
      final bodyRect = Rect.fromCenter(
        center: Offset(center.dx, center.dy + radius * 0.45),
        width: radius * 1.2,
        height: radius * 1.2,
      );
      // 绘制一个半圆形的弧作为身体
      canvas.drawArc(bodyRect, -pi * 1.2, pi * 0.4, false, _paint);
    }
  }

  @override
  bool shouldRepaint(covariant SuccessRegisterPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
