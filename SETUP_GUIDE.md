# Mommity App - Complete Setup & Deployment Guide

## 📱 Project Overview

**Mommity** is a beautiful, production-ready Flutter pregnancy tracking application with:
- ✨ Modern UI with Royal Blue & Pink theme
- 👥 Guest mode (preview features without login)
- 📚 Offline-first learning library
- ⚠️ Danger sign checker with local advisory logic
- ✅ Birth preparedness checklist
- 💬 Anonymous community forum
- 🔔 Smart notifications
- 🏗️ Clean architecture ready for Laravel backend

## 🚀 Quick Start

### Prerequisites
```bash
# Verify Flutter installation
flutter --version  # Should be 3.0.0 or higher
dart --version

# Check devices
flutter devices
```

### Installation Steps

1. **Extract the project** to your desired location

2. **Navigate to project directory**
```bash
cd mommity_app
```

3. **Install dependencies**
```bash
flutter pub get
```

4. **Run the app**
```bash
# For Android
flutter run

# For iOS  
flutter run -d ios

# For specific device
flutter run -d <device-id>
```

## 🔐 Test Credentials

For testing logged-in features:
- **Phone:** `677777777`
- **Password:** `password123`

## 📂 Project Structure

```
mommity_app/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── config/
│   │   ├── theme/                   # App theme & design system
│   │   ├── routes/                  # Navigation configuration
│   │   └── constants/               # App constants
│   ├── core/
│   │   ├── services/               # Core services (notifications, etc.)
│   │   └── utils/                   # Utility functions
│   ├── data/
│   │   ├── models/                  # Data models
│   │   ├── repositories/            # Data repositories
│   │   └── demo_data/               # Local demo data
│   ├── domain/
│   │   ├── entities/                # Business entities
│   │   └── usecases/                # Business logic
│   └── presentation/
│       ├── screens/                 # All app screens
│       ├── widgets/                 # Reusable widgets
│       └── providers/               # State management
├── assets/
│   ├── data/                        # JSON demo data
│   ├── images/                      # Images
│   └── icons/                       # Icons
├── android/                         # Android configuration
├── ios/                             # iOS configuration
└── pubspec.yaml                     # Dependencies

```

## 🎨 Design System

### Color Palette
```dart
Primary (Royal Blue): #4361EE
Accent (Pink): #F72585
Background: #FFFFFF
Text Primary: #1A1A1A
Text Secondary: #6B7280
Success: #10B981
Warning: #F59E0B
Danger: #EF4444
```

### Typography
- Font Family: Poppins
- Sizes: 32/28/24/20/18/16/14/12 pt
- Weights: Regular (400), Medium (500), SemiBold (600), Bold (700)

### Components
- Border Radius: 12-24px (rounded corners)
- Card Elevation: Soft shadows
- Button Height: 56px minimum
- Icon Sizes: 20/24/32/48px

## 📱 App Features & Screens

### Authentication Flow
1. **Splash Screen** → Animated logo introduction
2. **Welcome Screen** → App introduction with illustration
3. **Login Screen** → Phone/password or guest mode
4. **Onboarding** → 3-step setup process
   - Account details
   - Pregnancy information
   - Circle of support

### Main App Features

#### 1. Home Screen
- Personalized greeting
- Pregnancy progress tracker
- Baby development info
- Daily reminders
- Quick action cards

#### 2. Learning Library
- 5+ comprehensive lessons
- Topics: Nutrition, Danger Signs, Exercise, Minor Ailments, Birth Prep
- Interactive quizzes
- Fun facts
- Offline access

#### 3. Danger Sign Checker
- Symptom input form
- Intensity rating (1-10)
- Rule-based risk assessment
- Emergency guidance
- Disclaimer notice

#### 4. Birth Preparedness Checklist
- 40+ checklist items
- 6 categories:
  - Documents
  - Hospital supplies
  - Personal items
  - Baby essentials
  - Home preparation
  - Emergency contacts
- Progress tracking
- Notes capability

#### 5. Community Forum
- Anonymous posting
- Regional categories
- Read-only in guest mode
- Posting available when logged in
- Safe, supportive environment

#### 6. Calendar
- Gestational age tracking
- Expected delivery date
- ANC appointment reminders
- Weekly summaries

#### 7. Settings
- Notification preferences
- Push/SMS/Email toggles
- Account management
- Help & support links
- Privacy policy
- Logout option

## 🔔 Notification System

The app includes a notification framework ready for:
- Daily pregnancy tips
- Weekly summaries
- Hydration reminders
- ANC appointment alerts
- Danger sign alerts

## 🗄️ Data Management

### Local Storage (Demo Mode)
- Uses Hive for fast local storage
- Shared Preferences for settings
- Secure storage for auth tokens
- JSON files for lesson content

### Backend Integration (Future)
The app is architected for easy Laravel backend integration:

```dart
// In lib/config/constants/app_constants.dart
static const String apiBaseUrl = 'https://api.mommity.com';
static const bool useDemoData = true; // Switch to false when backend ready
```

Repository pattern allows switching from local to remote:
```dart
// Local implementation (current)
class LocalPregnancyRepository implements PregnancyRepository {
  // Uses local JSON & Hive
}

// API implementation (future)
class ApiPregnancyRepository implements PregnancyRepository {
  // Uses Laravel API endpoints
}
```

## 🧪 Testing

### Manual Testing Checklist
- [ ] Splash screen animation
- [ ] Navigation flow
- [ ] Guest mode access
- [ ] Login with test credentials
- [ ] Onboarding completion
- [ ] Home screen data display
- [ ] Learn screen navigation
- [ ] Lesson reading & quiz
- [ ] Danger checker form
- [ ] Checklist interaction
- [ ] Community browsing
- [ ] Settings toggles
- [ ] Bottom navigation
- [ ] Back button handling

### Test Scenarios

**Guest Mode:**
```
1. Launch app
2. Click "Continue in Preview Mode"
3. Verify banner: "You're in Preview Mode"
4. Access all features except posting
5. Verify community is read-only
```

**Logged-in Mode:**
```
1. Login with 677777777 / password123
2. Complete onboarding
3. Verify personalized home screen
4. Test community posting
5. Verify notification settings
```

## 🔧 Troubleshooting

### Common Issues

**1. Package errors**
```bash
flutter clean
flutter pub get
```

**2. Build failures**
```bash
# Android
cd android && ./gradlew clean && cd ..

# iOS
cd ios && pod install && cd ..
```

**3. Hot reload not working**
```bash
# Press 'r' in terminal OR
flutter run --hot
```

**4. Google Fonts not loading**
- Check internet connection for first load
- Fonts will cache after first download

### Platform-Specific Issues

**Android:**
- Minimum SDK: 21 (Android 5.0)
- Target SDK: 33
- If gradle errors: Update Android Studio

**iOS:**
- Minimum iOS: 12.0
- Run on simulator: `flutter run -d "iPhone 14"`
- For real device: Configure signing in Xcode

## 📦 Building for Release

### Android APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle (for Play Store)
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS
```bash
flutter build ios --release
# Then open in Xcode and archive
```

## 🔐 Security Notes

1. **Never commit:**
   - API keys
   - Firebase configuration files
   - Keystore files
   - Provisioning profiles

2. **Use environment variables** for sensitive data

3. **Implement certificate pinning** for production API calls

4. **Enable ProGuard/R8** for Android release builds

## 🚀 Backend Integration Roadmap

When your Laravel backend is ready:

1. **Update API base URL**
```dart
// lib/config/constants/app_constants.dart
static const String apiBaseUrl = 'https://your-api.com';
static const bool useDemoData = false;
```

2. **Implement API client**
```dart
// lib/data/datasources/api_client.dart
class ApiClient {
  final Dio dio;
  
  Future<User> login(String phone, String password) async {
    final response = await dio.post('/auth/login', data: {
      'phone': phone,
      'password': password,
    });
    return User.fromJson(response.data);
  }
}
```

3. **Update repositories**
```dart
// Switch repository implementations in providers
final pregnancyRepositoryProvider = Provider<PregnancyRepository>((ref) {
  return AppConstants.useDemoData
      ? LocalPregnancyRepository()
      : ApiPregnancyRepository();
});
```

4. **Test API integration**
5. **Deploy to production**

## 📝 License & Support

**License:** Proprietary - All rights reserved

**Support:**
- Check GitHub issues
- Contact development team
- Review documentation

## 🎯 Next Steps

1. ✅ Test the app thoroughly
2. ✅ Customize branding if needed  
3. ✅ Add real pregnancy content
4. ✅ Set up Laravel backend
5. ✅ Configure Firebase
6. ✅ Test API integration
7. ✅ Beta testing with users
8. ✅ Submit to app stores

---

## 📞 Quick Commands Reference

```bash
# Install dependencies
flutter pub get

# Run app
flutter run

# Run on specific device
flutter devices
flutter run -d <device-id>

# Check for issues
flutter doctor

# Clean build
flutter clean

# Build release
flutter build apk --release

# Analyze code
flutter analyze

# Format code
flutter format .

# Update dependencies
flutter pub upgrade
```

---

**Built with ❤️ for expectant mothers everywhere**
