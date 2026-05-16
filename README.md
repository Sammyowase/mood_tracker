# Mood Tracker

A modern Flutter web application for tracking daily emotions with custom-painted mood faces.

## Overview

Mood Tracker is a clean, responsive web app that allows users to log their moods and view their emotional history in an elegant timeline interface. Built with Flutter for web, it demonstrates clean architecture, custom painting, and smooth animations.

## Features

- **Custom Painted Faces**: All mood faces are drawn manually using Flutter's CustomPainter API
- **Three Mood Types**: Happy, Neutral, and Sad with distinct facial expressions
- **Interactive Timeline**: Horizontally scrollable history of the latest 7 mood entries
- **Smooth Animations**: Tap animations and hover effects for enhanced UX
- **Responsive Design**: Optimized for desktop, tablet, and mobile browsers
- **Modern UI**: Clean Material 3 design with a professional blue color scheme (#0077B7)
- **State Management**: Provider pattern for reactive state updates

## Tech Stack

- **Framework**: Flutter (Web)
- **Language**: Dart
- **State Management**: Provider
- **UI**: Material 3, CustomPainter
- **Deployment**: Firebase Hosting (ready)

## Getting Started

### Prerequisites

- Flutter SDK (3.7.2 or higher)
- Chrome or any modern web browser

### Installation

1. Clone the repository
2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run -d chrome
```

### Build for Production

```bash
flutter build web --release
```

## Project Architecture

The app follows clean architecture principles with clear separation of concerns:

- **Core**: Constants, theme configuration
- **Models**: Data models (MoodEntry, MoodType enum)
- **Providers**: State management logic
- **Painters**: CustomPainter implementations
- **Widgets**: Reusable UI components
- **Screens**: Top-level screen layouts

## Key Implementation Details

### CustomPainter Mood Faces

All mood faces are drawn using Flutter's Canvas API:
- `drawCircle()` for face outline and eyes
- `drawArc()` for smile/frown curves
- `drawLine()` for eyebrows and neutral mouth
- No emojis, SVGs, or image assets used

### State Management

Provider pattern manages mood history:
- Add new mood entries
- Maintain latest 7 entries
- Notify listeners on state changes

### Animations

- Scale animation on timeline card tap (400ms)
- Smooth hover transitions (200ms)
- Bounce effect using TweenSequence

## Deployment

See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed deployment instructions.

## License

This project is created for educational and assessment purposes.
