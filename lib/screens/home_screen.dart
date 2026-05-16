import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../widgets/mood_selector.dart';
import '../widgets/mood_timeline.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFFFF6E9),
              const Color(0xFFE8F5FF),
              const Color(0xFFF0E7FF),
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxWidth = constraints.maxWidth > 1200 ? 1200.0 : constraints.maxWidth;
              
              return Center(
                child: SingleChildScrollView(
                  child: Container(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    padding: EdgeInsets.symmetric(
                      horizontal: constraints.maxWidth > 600 ? 48 : 24,
                      vertical: 48,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Header
                        Column(
                          children: [
                            Text(
                              AppConstants.appTitle,
                              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                fontSize: constraints.maxWidth > 600 ? 40 : 32,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              AppConstants.appSubtitle,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontSize: 16,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 64),
                        
                        // Mood Selector Section
                        Column(
                          children: [
                            Text(
                              'How are you feeling?',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: AppConstants.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 24),
                            const MoodSelector(),
                          ],
                        ),
                        
                        const SizedBox(height: 80),
                        
                        // Timeline Section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                'Your Mood History',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: AppConstants.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            const MoodTimeline(),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
