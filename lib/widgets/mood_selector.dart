import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/mood_entry.dart';
import '../providers/mood_provider.dart';
import 'mood_button.dart';

class MoodSelector extends StatelessWidget {
  const MoodSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        final spacing = isMobile ? 12.0 : 16.0;
        
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          alignment: WrapAlignment.center,
          children: [
            MoodButton(
              mood: MoodType.happy,
              onTap: () => _onMoodSelected(context, MoodType.happy),
            ),
            MoodButton(
              mood: MoodType.neutral,
              onTap: () => _onMoodSelected(context, MoodType.neutral),
            ),
            MoodButton(
              mood: MoodType.sad,
              onTap: () => _onMoodSelected(context, MoodType.sad),
            ),
          ],
        );
      },
    );
  }

  void _onMoodSelected(BuildContext context, MoodType mood) {
    context.read<MoodProvider>().addMood(mood);
  }
}
