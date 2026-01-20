import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/constants/app_constants.dart';
import '../../data/datasources/local_storage.dart';
import 'checklist_provider.dart';
import 'circle_provider.dart';
import 'notification_prefs_provider.dart';
import 'profile_provider.dart';
import 'pregnancy_provider.dart';

class AuthState {
  final bool isLoggedIn;
  final bool isGuest;
  final bool hasCompletedOnboarding;

  const AuthState({
    required this.isLoggedIn,
    required this.isGuest,
    required this.hasCompletedOnboarding,
  });

  factory AuthState.initial() => const AuthState(
        isLoggedIn: false,
        isGuest: false,
        hasCompletedOnboarding: false,
      );
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState(
      isLoggedIn: LocalStorage.isLoggedIn,
      isGuest: LocalStorage.isGuest,
      hasCompletedOnboarding: LocalStorage.hasCompletedOnboarding,
    );
  }

  Future<bool> login(String phone, String password) async {
    if (phone.trim() == AppConstants.testPhone &&
        password == AppConstants.testPassword) {
      await LocalStorage.setLoggedIn(true);
      await LocalStorage.setGuest(false);
      state = AuthState(
        isLoggedIn: true,
        isGuest: false,
        hasCompletedOnboarding: LocalStorage.hasCompletedOnboarding,
      );
      return true;
    }
    return false;
  }

  Future<void> switchToGuest() async {
    await LocalStorage.setGuest(true);
    await LocalStorage.setLoggedIn(false);
    state = AuthState(
      isLoggedIn: false,
      isGuest: true,
      hasCompletedOnboarding: false,
    );
  }

  Future<void> logout() async {
    await LocalStorage.clearAll();
    ref.invalidate(profileProvider);
    ref.invalidate(pregnancyProvider);
    ref.invalidate(circleProvider);
    ref.invalidate(notificationPrefsProvider);
    ref.invalidate(checklistProvider);
    state = AuthState.initial();
  }

  Future<void> completeOnboarding() async {
    await LocalStorage.setOnboardingComplete(true);
    state = AuthState(
      isLoggedIn: state.isLoggedIn,
      isGuest: state.isGuest,
      hasCompletedOnboarding: true,
    );
  }
}

final authProvider =
    NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
