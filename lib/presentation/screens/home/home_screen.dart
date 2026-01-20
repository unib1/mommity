import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../application/providers/auth_provider.dart';
import '../../../../application/providers/pregnancy_provider.dart';
import '../../../../application/providers/profile_provider.dart';
import '../../../../config/constants/app_constants.dart';
import '../../../../config/routes/app_router.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../core/utils/baby_sizes.dart';
import '../../../../domain/entities/pregnancy.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static String _surname(String? fullName) {
    if (fullName == null || fullName.trim().isEmpty) return 'there';
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.length > 1 ? parts.last : parts.first;
  }

  static String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isGuest = ref.watch(authProvider).isGuest;
    final profile = ref.watch(profileProvider);
    final pregnancy = ref.watch(pregnancyProvider);
    final p = pregnancy ?? (isGuest ? samplePregnancy : null);
    final surname = isGuest ? 'there' : _surname(profile?.fullName);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mommity'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push(Routes.settings),
          ),
        ],
      ),
      body: p == null
          ? _buildEmpty(context)
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGreetingCard(context, '$surname'),
                  const SizedBox(height: 20),
                  _buildPregnancyProgressCard(context, p),
                  const SizedBox(height: 20),
                  _buildBabyInfoCard(context, p.currentWeek),
                  const SizedBox(height: 20),
                  _buildReminderCards(context, p),
                ],
              ),
            ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.pregnant_woman, size: 64, color: AppTheme.textLight),
            const SizedBox(height: 16),
            Text(
              'Add your pregnancy details in Settings or complete onboarding',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGreetingCard(BuildContext context, String name) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 30,
              child: Icon(Icons.person, size: 35),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_greeting()}, $name',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(
                    'How are you feeling today?',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPregnancyProgressCard(BuildContext context, Pregnancy p) {
    final weeks = p.currentWeek;
    final total = AppConstants.averagePregnancyWeeks;
    final progress = (weeks / total).clamp(0.0, 1.0);
    return Card(
      color: AppTheme.primaryBlue,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Pregnancy Journey',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '$weeks weeks out of $total',
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white30,
              valueColor: const AlwaysStoppedAnimation(AppTheme.accentPink),
            ),
            const SizedBox(height: 16),
            Text(
              '${p.trimester} Trimester',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBabyInfoCard(BuildContext context, int week) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Little One is Growing!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(
              'Your baby is about the size of ${babySizeByWeek(week)}.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReminderCards(BuildContext context, Pregnancy p) {
    final nextAnc = p.nextAncBooking != null
        ? DateFormat('MMM d, y').format(p.nextAncBooking!)
        : '—';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Reminders',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        _reminderCard('Next ANC Visit', nextAnc, Icons.calendar_today, AppTheme.primaryBlue),
        _reminderCard('Hydration', 'Drink 8 glasses today', Icons.water_drop, AppTheme.successGreen),
        _reminderCard('Nutrition', 'Eat vegetables & fruits', Icons.restaurant, AppTheme.accentPink),
      ],
    );
  }

  Widget _reminderCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
