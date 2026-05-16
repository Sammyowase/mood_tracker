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
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: AppConstants.surfaceWhite,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppConstants.border),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.timeline,
                  size: 48,
                  color: AppConstants.textSecondary.withOpacity(0.5),
                ),
                const SizedBox(height: 16),
                Text(
                  'No mood entries yet',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppConstants.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select a mood above to start tracking',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppConstants.textSecondary.withOpacity(0.7),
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
