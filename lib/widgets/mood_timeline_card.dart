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
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final cardWidth = isMobile ? 130.0 : 150.0;
    final cardPadding = isMobile ? 16.0 : 20.0;
    final faceSize = isMobile ? 50.0 : 60.0;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()
            ..scale(_isHovered ? 1.05 : 1.0)
            ..rotateZ(_isHovered ? -0.02 : 0),
          width: cardWidth,
          padding: EdgeInsets.all(cardPadding),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                widget.entry.accentColor.withOpacity(0.15),
                widget.entry.accentColor.withOpacity(0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _isHovered
                  ? widget.entry.accentColor
                  : widget.entry.accentColor.withOpacity(0.3),
              width: _isHovered ? 3 : 2,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.entry.accentColor.withOpacity(_isHovered ? 0.3 : 0.15),
                blurRadius: _isHovered ? 16 : 8,
                offset: Offset(0, _isHovered ? 6 : 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 10 : 12,
                  vertical: isMobile ? 5 : 6,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget.entry.accentColor.withOpacity(0.3),
                      widget.entry.accentColor.withOpacity(0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: widget.entry.accentColor.withOpacity(0.5),
                    width: 1.5,
                  ),
                ),
                child: Text(
                  _formatDate(widget.entry.timestamp),
                  style: TextStyle(
                    fontSize: isMobile ? 10 : 11,
                    fontWeight: FontWeight.bold,
                    color: widget.entry.accentColor,
                  ),
                ),
              ),
              SizedBox(height: isMobile ? 12 : 16),
              AnimatedMoodFace(
                mood: widget.entry.mood,
                color: widget.entry.accentColor,
                size: faceSize,
                animate: _animate,
              ),
              SizedBox(height: isMobile ? 10 : 12),
              Text(
                widget.entry.moodName,
                style: TextStyle(
                  fontSize: isMobile ? 13 : 14,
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
