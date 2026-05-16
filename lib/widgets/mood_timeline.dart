import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/mood_provider.dart';
import '../core/constants/app_constants.dart';
import 'mood_timeline_card.dart';

class MoodTimeline extends StatelessWidget {
  const MoodTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodProvider>(
      builder: (context, moodProvider, child) {
        if (moodProvider.moodHistory.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(48),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppConstants.border.withOpacity(0.5)),
            ),
            child: Column(
              children: [
                Text(
                  'No mood entries yet',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppConstants.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select a mood above to start tracking',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppConstants.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: moodProvider.moodHistory.map((entry) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: MoodTimelineCard(
                  entry: entry,
                  onTap: () {},
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
