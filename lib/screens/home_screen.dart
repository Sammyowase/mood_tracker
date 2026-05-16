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
              final isMobile = constraints.maxWidth < 600;
              final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1024;
              final isDesktop = constraints.maxWidth >= 1024;
              
              final maxWidth = isDesktop ? 1200.0 : constraints.maxWidth;
              final horizontalPadding = isMobile ? 16.0 : (isTablet ? 32.0 : 48.0);
              final verticalPadding = isMobile ? 24.0 : 48.0;
              final titleSize = isMobile ? 28.0 : (isTablet ? 36.0 : 44.0);
              final subtitleSize = isMobile ? 14.0 : 16.0;
              final sectionTitleSize = isMobile ? 18.0 : 22.0;
              
              return Center(
                child: SingleChildScrollView(
                  child: Container(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: verticalPadding,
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
                                fontSize: titleSize,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: isMobile ? 6 : 8),
                            Text(
                              AppConstants.appSubtitle,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontSize: subtitleSize,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                        
                        SizedBox(height: isMobile ? 40 : (isTablet ? 56 : 64)),
                        
                        // Mood Selector Section
                        Column(
                          children: [
                            Text(
                              'How are you feeling?',
                              style: TextStyle(
                                fontSize: sectionTitleSize,
                                fontWeight: FontWeight.w600,
                                color: AppConstants.textPrimary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: isMobile ? 20 : 24),
                            const MoodSelector(),
                          ],
                        ),
                        
                        SizedBox(height: isMobile ? 48 : (isTablet ? 64 : 80)),
                        
                        // Timeline Section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                'Your Mood History',
                                style: TextStyle(
                                  fontSize: sectionTitleSize,
                                  fontWeight: FontWeight.w600,
                                  color: AppConstants.textPrimary,
                                ),
                              ),
                            ),
                            SizedBox(height: isMobile ? 16 : 24),
                            const MoodTimeline(),
                          ],
                        ),
                        SizedBox(height: isMobile ? 24 : 32),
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
