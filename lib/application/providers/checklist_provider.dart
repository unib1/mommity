import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_storage.dart';

class ChecklistItemState {
  final bool checked;
  final String notes;

  const ChecklistItemState({this.checked = false, this.notes = ''});

  Map<String, dynamic> toJson() => {'checked': checked, 'notes': notes};

  factory ChecklistItemState.fromJson(Map<String, dynamic> j) {
    return ChecklistItemState(
      checked: j['checked'] as bool? ?? false,
      notes: j['notes'] as String? ?? '',
    );
  }
}

class ChecklistNotifier extends Notifier<Map<String, ChecklistItemState>> {
  @override
  Map<String, ChecklistItemState> build() {
    final j = LocalStorage.checklistJson;
    if (j == null || j.isEmpty) return {};
    try {
      final m = jsonDecode(j) as Map<String, dynamic>?;
      if (m == null) return {};
      return m.map((k, v) => MapEntry(
          k, ChecklistItemState.fromJson((v as Map?)?.cast<String, dynamic>() ?? {})));
    } catch (_) {
      return {};
    }
  }

  Future<void> setItem(String itemId, bool checked, [String notes = '']) async {
    final next = Map<String, ChecklistItemState>.from(state);
    next[itemId] = ChecklistItemState(checked: checked, notes: notes);
    state = next;
    await LocalStorage.setChecklistJson(
        jsonEncode(next.map((k, v) => MapEntry(k, v.toJson()))));
  }

  ChecklistItemState get(String itemId) =>
      state[itemId] ?? const ChecklistItemState();
}

final checklistProvider =
    NotifierProvider<ChecklistNotifier, Map<String, ChecklistItemState>>(
        ChecklistNotifier.new);
