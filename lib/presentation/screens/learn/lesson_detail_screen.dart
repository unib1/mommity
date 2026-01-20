import 'package:flutter/material.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../data/repositories/lessons_repository.dart';
import '../../../../domain/entities/lesson.dart';

class LessonDetailScreen extends StatelessWidget {
  final String lessonId;

  const LessonDetailScreen({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Lesson?>(
      future: LessonsRepository.getById(lessonId),
      builder: (context, sn) {
        if (sn.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: AppBar(title: const Text('Lesson')),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        final lesson = sn.data;
        if (lesson == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Lesson')),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.menu_book, size: 48, color: AppTheme.textLight),
                  const SizedBox(height: 16),
                  Text('Lesson not found', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Go back'),
                  ),
                ],
              ),
            ),
          );
        }
        return Scaffold(
          appBar: AppBar(title: Text(lesson.title)),
          body: _LessonContent(lesson: lesson),
        );
      },
    );
  }
}

class _LessonContent extends StatelessWidget {
  final Lesson lesson;

  const _LessonContent({required this.lesson});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lesson.title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '${lesson.estimatedReadTime} min read · ${lesson.category}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          _buildContent(lesson.content, context),
          if (lesson.funFact != null && lesson.funFact!.isNotEmpty) ...[
            const SizedBox(height: 24),
            Card(
              color: AppTheme.accentPink.withOpacity(0.08),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.lightbulb_outline, color: AppTheme.accentPink, size: 22),
                        const SizedBox(width: 8),
                        Text(
                          'Fun fact',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: AppTheme.accentPink,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(lesson.funFact!, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          ],
          if (lesson.quiz.isNotEmpty) ...[
            const SizedBox(height: 28),
            Text('Quiz', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            _QuizSection(questions: lesson.quiz),
          ],
        ],
      ),
    );
  }

  Widget _buildContent(String content, BuildContext context) {
    // Simple **bold** rendering: split by ** and alternate
    final spans = <TextSpan>[];
    final parts = content.split(RegExp(r'\*\*'));
    var bold = false;
    for (final p in parts) {
      spans.add(TextSpan(
        text: p,
        style: TextStyle(
          fontSize: 16,
          height: 1.5,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          color: AppTheme.textPrimary,
        ),
      ));
      bold = !bold;
    }
    return SelectableText.rich(TextSpan(children: spans));
  }
}

class _QuizSection extends StatefulWidget {
  final List<QuizQuestion> questions;

  const _QuizSection({required this.questions});

  @override
  State<_QuizSection> createState() => _QuizSectionState();
}

class _QuizSectionState extends State<_QuizSection> {
  final Map<int, int?> _selected = {};
  final Map<int, bool> _revealed = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < widget.questions.length; i++) _buildQuestion(i, widget.questions[i]),
      ],
    );
  }

  Widget _buildQuestion(int qIndex, QuizQuestion q) {
    final sel = _selected[qIndex];
    final rev = _revealed[qIndex] ?? false;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${qIndex + 1}. ${q.question}',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            const SizedBox(height: 12),
            ...List.generate(q.options.length, (oIdx) {
              final isChosen = sel == oIdx;
              final isCorrect = oIdx == q.correctAnswerIndex;
              Color? bg;
              if (rev) {
                if (isCorrect) bg = AppTheme.successGreen.withOpacity(0.15);
                else if (isChosen && !isCorrect) bg = AppTheme.dangerRed.withOpacity(0.1);
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: rev
                      ? null
                      : () {
                          setState(() {
                            _selected[qIndex] = oIdx;
                            _revealed[qIndex] = true;
                          });
                        },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: rev && isCorrect
                            ? AppTheme.successGreen
                            : (rev && isChosen && !isCorrect ? AppTheme.dangerRed : AppTheme.dividerColor),
                        width: rev ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          rev && isCorrect
                              ? Icons.check_circle
                              : (rev && isChosen && !isCorrect ? Icons.cancel : Icons.radio_button_unchecked),
                          size: 22,
                          color: rev && isCorrect
                              ? AppTheme.successGreen
                              : (rev && isChosen && !isCorrect ? AppTheme.dangerRed : AppTheme.textLight),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(q.options[oIdx])),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (rev && q.explanation != null && q.explanation!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, size: 18, color: AppTheme.primaryBlue),
                    const SizedBox(width: 8),
                    Expanded(child: Text(q.explanation!, style: Theme.of(context).textTheme.bodySmall)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
