import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../application/providers/auth_provider.dart';
import '../../../../config/routes/app_router.dart';
import '../../../../config/theme/app_theme.dart';
import '../birth_preparedness/birth_preparedness_screen.dart';
import '../calendar/calendar_screen.dart';
import '../community/community_screen.dart';
import '../danger_checker/danger_checker_screen.dart';
import '../home/home_screen.dart';
import '../learn/learn_screen.dart';

final currentIndexProvider = StateProvider<int>((ref) => 0);

class MainNavigationScreen extends ConsumerWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentIndexProvider);
    final isGuest = ref.watch(authProvider).isGuest;
    final screens = [
      const CalendarScreen(),
      const HomeScreen(),
      const LearnScreen(),
      const DangerCheckerScreen(),
      const BirthPreparednessScreen(),
      const CommunityScreen(),
    ];
    return Scaffold(
      body: Column(
        children: [
          if (isGuest) _GuestBanner(onLogin: () => context.go(Routes.login)),
          Expanded(
            child: IndexedStack(index: currentIndex, children: screens),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (i) => ref.read(currentIndexProvider.notifier).state = i,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryBlue,
        unselectedItemColor: AppTheme.textLight,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Cal'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Learn'),
          BottomNavigationBarItem(icon: Icon(Icons.warning), label: 'Danger'),
          BottomNavigationBarItem(icon: Icon(Icons.checklist), label: 'Birth'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Community'),
        ],
      ),
    );
  }
}

class _GuestBanner extends StatelessWidget {
  final VoidCallback onLogin;

  const _GuestBanner({required this.onLogin});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.warningYellow.withOpacity(0.15),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Icon(Icons.info_outline, size: 20, color: AppTheme.warningYellow.withOpacity(0.9)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "You're in Preview Mode. Log in to save your progress and link partner support.",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textPrimary,
                        fontSize: 12,
                      ),
                ),
              ),
              TextButton(
                onPressed: onLogin,
                child: const Text('Log in'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
