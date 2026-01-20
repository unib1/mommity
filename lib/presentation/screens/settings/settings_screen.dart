import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../application/providers/auth_provider.dart';
import '../../../../application/providers/notification_prefs_provider.dart';
import '../../../../application/providers/profile_provider.dart';
import '../../../../config/routes/app_router.dart';
import '../../../../config/theme/app_theme.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isGuest = ref.watch(authProvider).isGuest;
    final profile = ref.watch(profileProvider);
    final prefs = ref.watch(notificationPrefsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
          ),
          ListTile(
            title: Text(
              isGuest ? 'Guest' : (profile?.fullName ?? 'User'),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Text(isGuest ? 'Log in to save your data' : (profile?.phoneNumber ?? '')),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('NOTIFICATIONS', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textSecondary)),
          ),
          SwitchListTile(
            value: prefs.push,
            onChanged: (v) => ref.read(notificationPrefsProvider.notifier).save(NotificationPrefs(push: v, sms: prefs.sms, email: prefs.email)),
            title: const Text('Push Notifications'),
          ),
          SwitchListTile(
            value: prefs.sms,
            onChanged: (v) => ref.read(notificationPrefsProvider.notifier).save(NotificationPrefs(push: prefs.push, sms: v, email: prefs.email)),
            title: const Text('SMS Fallback'),
          ),
          SwitchListTile(
            value: prefs.email,
            onChanged: (v) => ref.read(notificationPrefsProvider.notifier).save(NotificationPrefs(push: prefs.push, sms: prefs.sms, email: v)),
            title: const Text('Email Summaries'),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('SUPPORT', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textSecondary)),
          ),
          ListTile(
            leading: const Icon(Icons.lock_reset),
            title: const Text('Reset password'),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reset password will be available when the backend is connected.'))),
          ),
          ListTile(
            leading: const Icon(Icons.chat_outlined),
            title: const Text('Chat with team'),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Chat support coming soon.'))),
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Privacy Policy'),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Legal and privacy information will be available here.'))),
          ),
          if (isGuest)
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('Log in'),
              onTap: () => context.go(Routes.login),
            )
          else ...[
            ListTile(
              leading: const Icon(Icons.preview_outlined),
              title: const Text('Switch to Preview Mode'),
              subtitle: const Text('Use the app without saving data'),
              onTap: () async {
                await ref.read(authProvider.notifier).switchToGuest();
                if (context.mounted) context.go(Routes.main);
              },
            ),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text('Logout'),
              onTap: () async {
                await ref.read(authProvider.notifier).logout();
                if (context.mounted) context.go(Routes.login);
              },
            ),
          ],
        ],
      ),
    );
  }
}
