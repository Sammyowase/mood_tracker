# Mood Tracker - Deployment Guide

## Prerequisites
- Flutter SDK installed
- Firebase CLI installed (`npm install -g firebase-tools`)
- Firebase project created

## Build for Production

```bash
flutter build web --release
```

## Deploy to Firebase Hosting

1. Login to Firebase:
```bash
firebase login
```

2. Initialize Firebase (if not already done):
```bash
firebase init hosting
```

3. Update `.firebaserc` with your Firebase project ID

4. Deploy:
```bash
firebase deploy
```

## Local Testing

Run the app locally:
```bash
flutter run -d chrome
```

Or serve the built web app:
```bash
firebase serve
```

## Project Structure

```
lib/
 ├── main.dart                    # App entry point
 ├── core/
 │    ├── constants/              # App constants and colors
 │    └── theme/                  # Material theme configuration
 ├── models/
 │    └── mood_entry.dart         # Mood entry data model
 ├── providers/
 │    └── mood_provider.dart      # State management with Provider
 ├── painters/
 │    └── mood_face_painter.dart  # CustomPainter for mood faces
 ├── widgets/
 │    ├── mood_selector.dart      # Mood selection UI
 │    ├── mood_button.dart        # Individual mood button
 │    ├── mood_timeline.dart      # Timeline container
 │    ├── mood_timeline_card.dart # Timeline card component
 │    └── animated_mood_face.dart # Animated face widget
 └── screens/
      └── home_screen.dart        # Main home screen
```

## Features

- ✅ Custom painted mood faces (Happy, Neutral, Sad)
- ✅ Provider state management
- ✅ Horizontal scrollable timeline
- ✅ Animated interactions on tap
- ✅ Responsive layout (mobile, tablet, desktop)
- ✅ Modern Material 3 design
- ✅ Hover effects for web
- ✅ Stores latest 7 mood entries

## Tech Stack

- Flutter Web
- Dart
- Provider (State Management)
- CustomPainter (Manual drawing)
- Material 3 UI
