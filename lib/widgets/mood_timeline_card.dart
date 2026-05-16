import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/mood_entry.dart';
import '../core/constants/app_constants.dart';
import 'animated_mood_face.dart';

class MoodTimelineCard extends StatefulWidget {
  final MoodEntry entry;
  final VoidCallback onTap;

  const MoodTimelineCard({
    super.key,
    required this.entry,
    required this.onTap,
  });

  @override
  State<MoodTimelineCard> createState() => _MoodTimelineCardState();
}

class _MoodTimelineCardState extends State<MoodTimelineCard> {
  bool _isHovered = false;
  bool _animate = false;

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final entryDate = DateTime(date.year, date.month, date.day);

    if (entryDate == today) {
      return 'Today ${DateFormat('HH:mm').format(date)}';
    } else if (entryDate == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    } else {
      return DateFormat('MMM d').format(date);
    }
  }

  void _handleTap() {
    setState(() => _animate = true);
    widget.onTap();
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() => _animate = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 140,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppConstants.surfaceWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered
                  ? widget.entry.accentColor
                  : AppConstants.border,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? widget.entry.accentColor.withOpacity(0.15)
                    : Colors.black.withOpacity(0.05),
                blurRadius: _isHovered ? 12 : 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: widget.entry.accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _formatDate(widget.entry.timestamp),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: widget.entry.accentColor,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AnimatedMoodFace(
                mood: widget.entry.mood,
                color: widget.entry.accentColor,
                size: 60,
                animate: _animate,
              ),
              const SizedBox(height: 12),
              Text(
                widget.entry.moodName,
                style: const TextStyle(
                  fontSize: 14,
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
