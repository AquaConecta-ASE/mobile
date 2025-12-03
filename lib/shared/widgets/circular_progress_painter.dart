import 'package:flutter/material.dart';
import 'dart:math';

/// A custom painter that draws a circular progress indicator
///
/// This painter creates a circular arc to represent progress,
/// with customizable colors, stroke width, and progress value.
class CircularProgressPainter extends CustomPainter {
  /// The progress value from 0.0 to 1.0
  final double progress;

  /// The width of the circular stroke
  final double strokeWidth;

  /// The background color of the circle
  final Color backgroundColor;

  /// The color of the progress arc
  final Color progressColor;

  /// Creates a circular progress painter
  ///
  /// Parameters:
  /// - [progress]: Value from 0.0 to 1.0 representing completion percentage
  /// - [strokeWidth]: Width of the circular stroke (default: 10.0)
  /// - [backgroundColor]: Color of the background circle (default: gray)
  /// - [progressColor]: Color of the progress arc (default: blue)
  CircularProgressPainter({
    required this.progress,
    this.strokeWidth = 10.0,
    this.backgroundColor = Colors.grey,
    this.progressColor = Colors.blue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2) - strokeWidth / 2;

    // Draw background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);
    const startAngle = -pi / 2; // Start from top
    final sweepAngle = 2 * pi * progress; // Progress in radians

    canvas.drawArc(rect, startAngle, sweepAngle, false, progressPaint);
  }

  @override
  bool shouldRepaint(CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.progressColor != progressColor;
  }
}

