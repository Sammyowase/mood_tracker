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
  bool _isPressed = false;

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

  Color get _accentColor {
    switch (widget.mood) {
      case MoodType.happy:
        return AppConstants.happyAccent;
      case MoodType.neutral:
        return AppConstants.neutralAccent;
      case MoodType.sad:
        return AppConstants.sadAccent;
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

  String get _moodEmoji {
    switch (widget.mood) {
      case MoodType.happy:
        return '✨';
      case MoodType.neutral:
        return '😌';
      case MoodType.sad:
        return '💙';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          transform: Matrix4.identity()
            ..scale(_isPressed ? 0.95 : (_isHovered ? 1.05 : 1.0)),
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _isHovered
                  ? [_moodColor.withOpacity(0.2), _accentColor.withOpacity(0.15)]
                  : [AppConstants.surfaceWhite, AppConstants.surfaceWhite],
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _isHovered ? _moodColor : AppConstants.border,
              width: _isHovered ? 3 : 2,
            ),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? _moodColor.withOpacity(0.3)
                    : Colors.black.withOpacity(0.05),
                blurRadius: _isHovered ? 20 : 8,
                offset: Offset(0, _isHovered ? 8 : 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedMoodFace(
                mood: widget.mood,
                color: _moodColor,
                size: 72,
              ),
              const SizedBox(height: 16),
              Text(
                _moodLabel,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _isHovered ? _moodColor : AppConstants.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _moodEmoji,
                style: const TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
