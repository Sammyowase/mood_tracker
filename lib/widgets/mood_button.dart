import 'package:flutter/material.dart';
import '../models/mood_entry.dart';
import '../core/constants/app_constants.dart';
import 'animated_mood_face.dart';

class MoodButton extends StatefulWidget {
  final MoodType mood;
  final VoidCallback onTap;

  const MoodButton({
    super.key,
    required this.mood,
    required this.onTap,
  });

  @override
  State<MoodButton> createState() => _MoodButtonState();
}

class _MoodButtonState extends State<MoodButton> {
  bool _isHovered = false;

  Color get _moodColor {
    switch (widget.mood) {
      case MoodType.happy:
        return AppConstants.happyColor;
      case MoodType.neutral:
        return AppConstants.neutralColor;
      case MoodType.sad:
        return AppConstants.sadColor;
    }
  }

  String get _moodLabel {
    switch (widget.mood) {
      case MoodType.happy:
        return 'Happy';
      case MoodType.neutral:
        return 'Neutral';
      case MoodType.sad:
        return 'Sad';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          decoration: BoxDecoration(
            color: AppConstants.surfaceWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isHovered ? _moodColor : AppConstants.border,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? _moodColor.withOpacity(0.15)
                    : Colors.black.withOpacity(0.05),
                blurRadius: _isHovered ? 16 : 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedMoodFace(
                mood: widget.mood,
                color: _moodColor,
                size: 64,
              ),
              const SizedBox(height: 12),
              Text(
                _moodLabel,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppConstants.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
