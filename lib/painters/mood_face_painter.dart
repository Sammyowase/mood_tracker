import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../models/mood_entry.dart';

class MoodFacePainter extends CustomPainter {
  final MoodType mood;
  final Color color;

  MoodFacePainter({
    required this.mood,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.2;

    // Draw gradient background circle
    final bgPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withOpacity(0.15),
          color.withOpacity(0.05),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, bgPaint);

    // Draw face outline with gradient
    final outlinePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.05
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius * 0.85, outlinePaint);

    switch (mood) {
      case MoodType.happy:
        _drawHappyFace(canvas, center, radius, color);
        break;
      case MoodType.neutral:
        _drawNeutralFace(canvas, center, radius, color);
        break;
      case MoodType.sad:
        _drawSadFace(canvas, center, radius, color);
        break;
    }
  }

  void _drawHappyFace(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Sparkly eyes
    final eyeY = center.dy - radius * 0.2;
    final eyeOffset = radius * 0.3;
    
    // Left eye - star shape
    _drawStar(canvas, Offset(center.dx - eyeOffset, eyeY), radius * 0.15, paint);
    _drawStar(canvas, Offset(center.dx + eyeOffset, eyeY), radius * 0.15, paint);

    // Big smile with open mouth
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = radius * 0.08;
    final smileRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy + radius * 0.15),
      width: radius * 1.2,
      height: radius * 0.9,
    );
    canvas.drawArc(smileRect, 0.3, 2.5, false, paint);

    // Rosy cheeks
    paint.style = PaintingStyle.fill;
    paint.color = color.withOpacity(0.3);
    canvas.drawCircle(Offset(center.dx - radius * 0.55, center.dy + radius * 0.1), radius * 0.15, paint);
    canvas.drawCircle(Offset(center.dx + radius * 0.55, center.dy + radius * 0.1), radius * 0.15, paint);
  }

  void _drawNeutralFace(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Simple dot eyes
    final eyeY = center.dy - radius * 0.2;
    final eyeOffset = radius * 0.3;
    canvas.drawCircle(Offset(center.dx - eyeOffset, eyeY), radius * 0.1, paint);
    canvas.drawCircle(Offset(center.dx + eyeOffset, eyeY), radius * 0.1, paint);

    // Wavy neutral mouth
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = radius * 0.06;
    paint.strokeCap = StrokeCap.round;
    
    final path = Path();
    final mouthY = center.dy + radius * 0.25;
    final mouthWidth = radius * 0.6;
    path.moveTo(center.dx - mouthWidth / 2, mouthY);
    path.quadraticBezierTo(
      center.dx - mouthWidth / 4, mouthY - radius * 0.05,
      center.dx, mouthY,
    );
    path.quadraticBezierTo(
      center.dx + mouthWidth / 4, mouthY + radius * 0.05,
      center.dx + mouthWidth / 2, mouthY,
    );
    canvas.drawPath(path, paint);
  }

  void _drawSadFace(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.06
      ..strokeCap = StrokeCap.round;

    // Sad eyes with tears
    final eyeY = center.dy - radius * 0.2;
    final eyeOffset = radius * 0.3;
    
    // Downturned eyes
    final leftEyePath = Path();
    leftEyePath.moveTo(center.dx - eyeOffset - radius * 0.12, eyeY);
    leftEyePath.quadraticBezierTo(
      center.dx - eyeOffset, eyeY + radius * 0.08,
      center.dx - eyeOffset + radius * 0.12, eyeY,
    );
    canvas.drawPath(leftEyePath, paint);

    final rightEyePath = Path();
    rightEyePath.moveTo(center.dx + eyeOffset - radius * 0.12, eyeY);
    rightEyePath.quadraticBezierTo(
      center.dx + eyeOffset, eyeY + radius * 0.08,
      center.dx + eyeOffset + radius * 0.12, eyeY,
    );
    canvas.drawPath(rightEyePath, paint);

    // Tears
    paint.style = PaintingStyle.fill;
    paint.color = color.withOpacity(0.4);
    final tearPath = Path();
    tearPath.moveTo(center.dx - eyeOffset, eyeY + radius * 0.1);
    tearPath.quadraticBezierTo(
      center.dx - eyeOffset - radius * 0.05, eyeY + radius * 0.3,
      center.dx - eyeOffset, eyeY + radius * 0.4,
    );
    tearPath.quadraticBezierTo(
      center.dx - eyeOffset + radius * 0.05, eyeY + radius * 0.3,
      center.dx - eyeOffset, eyeY + radius * 0.1,
    );
    canvas.drawPath(tearPath, paint);

    // Frown
    paint.style = PaintingStyle.stroke;
    paint.color = color;
    paint.strokeWidth = radius * 0.08;
    final frownRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy + radius * 0.6),
      width: radius * 1.0,
      height: radius * 0.7,
    );
    canvas.drawArc(frownRect, 3.5, 2.4, false, paint);
  }

  void _drawStar(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    for (int i = 0; i < 5; i++) {
      final angle = (i * 4 * math.pi / 5) - math.pi / 2;
      final x = center.dx + size * math.cos(angle);
      final y = center.dy + size * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant MoodFacePainter oldDelegate) {
    return oldDelegate.mood != mood || oldDelegate.color != color;
  }
}
