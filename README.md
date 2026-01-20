# Mommity - Pregnancy Tracking & Support App

A beautiful, production-grade Flutter mobile application for pregnancy tracking with offline-first capabilities and guest mode support.

## Features

- 🎨 **Beautiful UI** - Royal Blue & Pink theme with Poppins font
- 👥 **Guest Mode** - Access most features without login
- 📚 **Learning Library** - Offline lessons, quizzes, and myths
- ⚠️ **Danger Sign Checker** - Local advisory logic for symptoms
- ✅ **Birth Preparedness Checklist** - Track your preparation progress
- 📅 **Calendar** - Gestational age and EDD tracking
- 💬 **Community** - Anonymous regional support forums
- 🔔 **Smart Notifications** - Daily reminders and tips
- 🏗️ **Clean Architecture** - Ready for Laravel backend integration

## Quick Start

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / Xcode for mobile development

### Installation

1. Clone or extract the project
2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Test Credentials

For testing logged-in features:
- **Phone:** `677777777`
- **Password:** `password123`

## Project Structure

```
lib/
├── main.dart
├── config/
│   ├── theme/
│   ├── routes/
│   └── constants/
├── core/
│   ├── utils/
│   ├── services/
│   └── errors/
├── data/
│   ├── models/
│   ├── repositories/
│   ├── datasources/
│   └── demo_data/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── screens/
    ├── widgets/
    └── providers/
```

## App Modes

### Guest Mode (Preview Mode)
Users can access:
- Home pregnancy timeline (sample profile)
- Learning Library
- Danger Sign Checker
- Birth Preparedness Checklist
- Calendar
- Community (read-only)

### Logged-in Mode
Additional features:
- Profile saving
- Partner/guardian linking
- Notification preferences
- Community posting

## Future Backend Integration

The app is designed to connect to a Laravel backend:
- API base URL configurable in `lib/config/constants/api_constants.dart`
- Repository pattern allows easy switching from local to remote data
- DTO mapping prepared for API responses

## Design System

### Colors
- **Primary (Royal Blue):** `#4361EE`
- **Accent (Pink):** `#F72585`
- **Background:** `#FFFFFF`
- **Text Primary:** `#1A1A1A`
- **Text Secondary:** `#6B7280`

### Typography
- Font: Poppins
- Hierarchy: 32/24/18/16/14 pt

### Components
- Rounded cards (16-24 radius)
- Soft shadows
- Gentle animations
- Large tap targets (min 48x48)

## License

Proprietary - All rights reserved

## Support

For issues or questions, contact the development team.
