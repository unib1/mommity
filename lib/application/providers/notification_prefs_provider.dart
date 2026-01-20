import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_storage.dart';

class NotificationPrefs {
  final bool push;
  final bool sms;
  final bool email;

  const NotificationPrefs({
    this.push = true,
    this.sms = false,
    this.email = true,
  });

  Map<String, dynamic> toJson() => {'push': push, 'sms': sms, 'email': email};

  factory NotificationPrefs.fromJson(Map<String, dynamic> j) {
    return NotificationPrefs(
      push: j['push'] as bool? ?? true,
      sms: j['sms'] as bool? ?? false,
      email: j['email'] as bool? ?? true,
    );
  }
}

class NotificationPrefsNotifier extends Notifier<NotificationPrefs> {
  @override
  NotificationPrefs build() {
    final j = LocalStorage.notificationPrefsJson;
    if (j == null || j.isEmpty) return const NotificationPrefs();
    try {
      return NotificationPrefs.fromJson(
          jsonDecode(j) as Map<String, dynamic>);
    } catch (_) {
      return const NotificationPrefs();
    }
  }

  Future<void> save(NotificationPrefs p) async {
    await LocalStorage.setNotificationPrefsJson(jsonEncode(p.toJson()));
    state = p;
  }
}

final notificationPrefsProvider =
    NotifierProvider<NotificationPrefsNotifier, NotificationPrefs>(
        NotificationPrefsNotifier.new);
