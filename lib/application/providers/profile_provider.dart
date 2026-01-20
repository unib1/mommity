import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_storage.dart';
import '../../domain/entities/user.dart';

class ProfileNotifier extends Notifier<User?> {
  @override
  User? build() {
    final j = LocalStorage.userJson;
    if (j == null || j.isEmpty) return null;
    try {
      return User.fromJson(jsonDecode(j) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> save(User user) async {
    await LocalStorage.setUserJson(jsonEncode(user.toJson()));
    state = user;
  }

  Future<void> clear() async {
    await LocalStorage.setUserJson(null);
    state = null;
  }
}

final profileProvider = NotifierProvider<ProfileNotifier, User?>(ProfileNotifier.new);
