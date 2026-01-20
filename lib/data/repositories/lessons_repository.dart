import 'dart:convert';
import 'package:flutter/services.dart';
import '../../domain/entities/lesson.dart';

class LessonsRepository {
  static List<Lesson>? _cached;

  static Future<List<Lesson>> loadLessons() async {
    if (_cached != null) return _cached!;
    final str = await rootBundle.loadString('assets/data/lessons.json');
    final map = jsonDecode(str) as Map<String, dynamic>;
    final list = (map['lessons'] as List<dynamic>?) ?? [];
    _cached = list
        .map((e) => Lesson.fromJson(e as Map<String, dynamic>))
        .toList();
    return _cached!;
  }

  static Future<Lesson?> getById(String id) async {
    final list = await loadLessons();
    try {
      return list.firstWhere((l) => l.id == id);
    } catch (_) {
      return null;
    }
  }
}

/// Topic definition for the Learn grid. Maps to a lesson id.
class LearnTopic {
  final String title;
  final String lessonId;
  final int colorValue;

  const LearnTopic({
    required this.title,
    required this.lessonId,
    required this.colorValue,
  });
}

const List<LearnTopic> learnTopics = [
  LearnTopic(title: 'Minor Ailments', lessonId: 'minor_ailments', colorValue: 0xFF4361EE),
  LearnTopic(title: 'Nutrition', lessonId: 'nutrition_basics', colorValue: 0xFF10B981),
  LearnTopic(title: 'Danger Signs', lessonId: 'danger_signs', colorValue: 0xFFEF4444),
  LearnTopic(title: 'Echography', lessonId: 'echography_importance', colorValue: 0xFF8B5CF6),
  LearnTopic(title: 'Exercise', lessonId: 'exercise_safety', colorValue: 0xFFF59E0B),
  LearnTopic(title: 'Sex & Intimacy', lessonId: 'sex_positions_trimester', colorValue: 0xFFEC4899),
  LearnTopic(title: 'Medications', lessonId: 'medications', colorValue: 0xFF6B7280),
  LearnTopic(title: 'Birth Preparedness', lessonId: 'birth_preparedness', colorValue: 0xFFF59E0B),
  LearnTopic(title: 'PMTCT', lessonId: 'pmtct', colorValue: 0xFF059669),
];
