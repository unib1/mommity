class AppConstants {
  // App Info
  static const String appName = 'Mommity';
  static const String appSlogan = 'Nurturing You and Your Baby';
  
  // Test Credentials
  static const String testPhone = '677777777';
  static const String testPassword = 'password123';
  
  // API Configuration (for future Laravel backend)
  static const String apiBaseUrl = 'https://api.mommity.com'; // Update when backend is ready
  static const bool useDemoData = true; // Switch to false when backend is ready
  
  // Storage Keys
  static const String storageKeyAuth = 'auth_token';
  static const String storageKeyUser = 'user_data';
  static const String storageKeyIsLoggedIn = 'is_logged_in';
  static const String storageKeyIsGuest = 'is_guest';
  static const String storageKeyProfile = 'user_profile';
  static const String storageKeyPregnancy = 'pregnancy_data';
  static const String storageKeyCircleOfSupport = 'circle_of_support';
  static const String storageKeyNotifications = 'notification_preferences';
  static const String storageKeyChecklist = 'birth_checklist';
  static const String storageKeyOnboardingComplete = 'onboarding_complete';
  static const String storageKeyCommunityPosts = 'community_posts';

  // Pregnancy Constants
  static const int averagePregnancyWeeks = 40;
  static const int trimester1End = 12;
  static const int trimester2End = 27;
  
  // Danger Sign Severity Levels
  static const String severityLow = 'low';
  static const String severityModerate = 'moderate';
  static const String severityHigh = 'high';
  
  // Notification Channels
  static const String notificationChannelDaily = 'daily_reminders';
  static const String notificationChannelWeekly = 'weekly_summary';
  static const String notificationChannelDanger = 'danger_alerts';
  
  // Community Regions
  static const List<String> communityRegions = [
    'Centre',
    'Littoral',
    'West',
    'North-West',
    'South-West',
    'Far North',
    'North',
    'Adamawa',
    'East',
    'South',
  ];
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // UI Constants
  static const double borderRadiusSmall = 12.0;
  static const double borderRadiusMedium = 16.0;
  static const double borderRadiusLarge = 20.0;
  static const double borderRadiusXLarge = 24.0;
  
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  static const double iconSizeSmall = 20.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeXLarge = 48.0;
}
