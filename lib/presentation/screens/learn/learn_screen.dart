import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../data/repositories/lessons_repository.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  static IconData _iconFor(String lessonId) {
    switch (lessonId) {
      case 'minor_ailments': return Icons.healing;
      case 'nutrition_basics': return Icons.restaurant;
      case 'danger_signs': return Icons.warning;
      case 'echography_importance': return Icons.monitor_heart_outlined;
      case 'exercise_safety': return Icons.fitness_center;
      case 'sex_positions_trimester': return Icons.favorite_outline;
      case 'medications': return Icons.medical_services_outlined;
      case 'birth_preparedness': return Icons.child_care;
      case 'pmtct': return Icons.health_and_safety_outlined;
      default: return Icons.menu_book;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ANC Pocket Library')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.0,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: learnTopics.length,
          itemBuilder: (context, index) {
            final t = learnTopics[index];
            final color = Color(t.colorValue);
            return Card(
              child: InkWell(
                onTap: () => _openLesson(context, t.lessonId),
                borderRadius: BorderRadius.circular(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: color.withOpacity(0.15),
                      child: Icon(_iconFor(t.lessonId), size: 30, color: color),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        t.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _openLesson(BuildContext context, String lessonId) {
    context.push('/learn/lesson/$lessonId');
  }
}
