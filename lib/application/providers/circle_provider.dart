import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_storage.dart';

class CircleNotifier extends Notifier<List<Map<String, String>>> {
  @override
  List<Map<String, String>> build() {
    final j = LocalStorage.circleOfSupportJson;
    if (j == null || j.isEmpty) return [];
    try {
      final list = jsonDecode(j) as List<dynamic>?;
      if (list == null) return [];
      return list
          .map((e) => (e as Map).map((k, v) => MapEntry(k.toString(), (v ?? '').toString())))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> save(List<Map<String, String>> list) async {
    await LocalStorage.setCircleOfSupportJson(jsonEncode(list));
    state = List.from(list);
  }
}

final circleProvider =
    NotifierProvider<CircleNotifier, List<Map<String, String>>>(CircleNotifier.new);
