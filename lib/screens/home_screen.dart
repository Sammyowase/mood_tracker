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
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppConstants.background,
              AppConstants.lightBlue,
              const Color(0xFFD6EDFF),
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
              
              final maxWidth = isDesktop ? 1100.0 : constraints.maxWidth;
              final horizontalPadding = isMobile ? 20.0 : (isTablet ? 40.0 : 60.0);
              final verticalPadding = isMobile ? 32.0 : 60.0;
              
              return Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: maxWidth,
                      minHeight: constraints.maxHeight,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: verticalPadding,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Header with better spacing
                        _buildHeader(context, isMobile, isTablet),
                        
                        SizedBox(height: isMobile ? 48 : (isTablet ? 64 : 80)),
                        
                        // Mood Selector in card
                        _buildMoodSelectorCard(isMobile, isTablet),
                        
                        SizedBox(height: isMobile ? 56 : (isTablet ? 72 : 96)),
                        
                        // Timeline Section
                        _buildTimelineSection(isMobile, isTablet),
                        
                        SizedBox(height: 40),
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

  Widget _buildHeader(BuildContext context, bool isMobile, bool isTablet) {
    final titleSize = isMobile ? 32.0 : (isTablet ? 42.0 : 52.0);
    final subtitleSize = isMobile ? 15.0 : 17.0;
    
    return Column(
      children: [
        Text(
          AppConstants.appTitle,
          style: TextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.bold,
            color: AppConstants.primaryColor,
            letterSpacing: -0.5,
            height: 1.1,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(
          AppConstants.appSubtitle,
          style: TextStyle(
            fontSize: subtitleSize,
            color: AppConstants.textSecondary,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildMoodSelectorCard(bool isMobile, bool isTablet) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 28 : (isTablet ? 36 : 48)),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: AppConstants.border.withOpacity(0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppConstants.primaryColor.withOpacity(0.08),
            blurRadius: 40,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'How are you feeling today?',
            style: TextStyle(
              fontSize: isMobile ? 20 : 24,
              fontWeight: FontWeight.w600,
              color: AppConstants.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isMobile ? 28 : 36),
          const MoodSelector(),
        ],
      ),
    );
  }

  Widget _buildTimelineSection(bool isMobile, bool isTablet) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Your Mood History',
              style: TextStyle(
                fontSize: isMobile ? 20 : 24,
                fontWeight: FontWeight.w600,
                color: AppConstants.textPrimary,
              ),
            ),
          ],
        ),
        SizedBox(height: isMobile ? 20 : 28),
        const MoodTimeline(),
      ],
    );
  }
}
