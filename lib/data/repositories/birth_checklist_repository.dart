import 'dart:convert';
import 'package:flutter/services.dart';

class BirthChecklistCategory {
  final String id;
  final String category;
  final List<BirthChecklistItem> items;

  const BirthChecklistCategory({
    required this.id,
    required this.category,
    required this.items,
  });
}

class BirthChecklistItem {
  final String id;
  final String title;
  final String description;

  const BirthChecklistItem({
    required this.id,
    required this.title,
    required this.description,
  });
}

class BirthChecklistRepository {
  static List<BirthChecklistCategory>? _cached;

  static Future<List<BirthChecklistCategory>> load() async {
    if (_cached != null) return _cached!;
    final str = await rootBundle.loadString('assets/data/birth_checklist.json');
    final map = jsonDecode(str) as Map<String, dynamic>;
    final list = (map['checklist'] as List<dynamic>?) ?? [];
    _cached = list.map((c) {
      final cm = c as Map<String, dynamic>;
      final items = (cm['items'] as List<dynamic>?) ?? [];
      return BirthChecklistCategory(
        id: cm['id'] as String? ?? '',
        category: cm['category'] as String? ?? '',
        items: items.map((i) {
          final im = i as Map<String, dynamic>;
          return BirthChecklistItem(
            id: im['id'] as String? ?? '',
            title: im['title'] as String? ?? '',
            description: im['description'] as String? ?? '',
          );
        }).toList(),
      );
    }).toList();
    return _cached!;
  }
}
