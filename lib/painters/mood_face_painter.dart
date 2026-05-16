import 'package:flutter/material.dart';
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
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.04
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.5;

    // Draw face circle
    canvas.drawCircle(center, radius, paint);

    // Draw eyes
    final eyeY = center.dy - radius * 0.25;
    final eyeRadius = radius * 0.12;
    final eyeOffset = radius * 0.35;

    paint.style = PaintingStyle.fill;
    canvas.drawCircle(Offset(center.dx - eyeOffset, eyeY), eyeRadius, paint);
    canvas.drawCircle(Offset(center.dx + eyeOffset, eyeY), eyeRadius, paint);

    // Draw mouth based on mood
    paint.style = PaintingStyle.stroke;
    _drawMouth(canvas, center, radius, paint);

    // Draw eyebrows based on mood
    _drawEyebrows(canvas, center, radius, eyeOffset, paint);
  }

  void _drawMouth(Canvas canvas, Offset center, double radius, Paint paint) {
    final mouthY = center.dy + radius * 0.3;
    final mouthWidth = radius * 0.8;

    switch (mood) {
      case MoodType.happy:
        // Upward smile arc
        final rect = Rect.fromCenter(
          center: Offset(center.dx, mouthY),
          width: mouthWidth,
          height: radius * 0.6,
        );
        canvas.drawArc(rect, 0.2, 2.74, false, paint);
        break;

      case MoodType.neutral:
        // Flat mouth line
        canvas.drawLine(
          Offset(center.dx - mouthWidth / 2, mouthY),
          Offset(center.dx + mouthWidth / 2, mouthY),
          paint,
        );
        break;

      case MoodType.sad:
        // Downward frown arc
        final rect = Rect.fromCenter(
          center: Offset(center.dx, mouthY - radius * 0.2),
          width: mouthWidth,
          height: radius * 0.6,
        );
        canvas.drawArc(rect, 3.34, 2.74, false, paint);
        break;
    }
  }

  void _drawEyebrows(Canvas canvas, Offset center, double radius, double eyeOffset, Paint paint) {
    final browY = center.dy - radius * 0.5;
    final browWidth = radius * 0.3;

    switch (mood) {
      case MoodType.happy:
        // Relaxed eyebrows (slightly curved)
        canvas.drawLine(
          Offset(center.dx - eyeOffset - browWidth / 2, browY),
          Offset(center.dx - eyeOffset + browWidth / 2, browY - radius * 0.05),
          paint,
        );
        canvas.drawLine(
          Offset(center.dx + eyeOffset - browWidth / 2, browY - radius * 0.05),
          Offset(center.dx + eyeOffset + browWidth / 2, browY),
          paint,
        );
        break;

      case MoodType.neutral:
        // Straight eyebrows
        canvas.drawLine(
          Offset(center.dx - eyeOffset - browWidth / 2, browY),
          Offset(center.dx - eyeOffset + browWidth / 2, browY),
          paint,
        );
        canvas.drawLine(
          Offset(center.dx + eyeOffset - browWidth / 2, browY),
          Offset(center.dx + eyeOffset + browWidth / 2, browY),
          paint,
        );
        break;

      case MoodType.sad:
        // Angled eyebrows (downward)
        canvas.drawLine(
          Offset(center.dx - eyeOffset - browWidth / 2, browY + radius * 0.05),
          Offset(center.dx - eyeOffset + browWidth / 2, browY),
          paint,
        );
        canvas.drawLine(
          Offset(center.dx + eyeOffset - browWidth / 2, browY),
          Offset(center.dx + eyeOffset + browWidth / 2, browY + radius * 0.05),
          paint,
        );
        break;
    }
  }

  @override
  bool shouldRepaint(covariant MoodFacePainter oldDelegate) {
    return oldDelegate.mood != mood || oldDelegate.color != color;
  }
}
