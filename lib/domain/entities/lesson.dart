import 'package:equatable/equatable.dart';

class Lesson extends Equatable {
  final String id;
  final String title;
  final String category;
  final String content;
  final String? funFact;
  final List<QuizQuestion> quiz;
  final String? iconName;
  final int estimatedReadTime;

  const Lesson({
    required this.id,
    required this.title,
    required this.category,
    required this.content,
    this.funFact,
    required this.quiz,
    this.iconName,
    this.estimatedReadTime = 5,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'content': content,
      'funFact': funFact,
      'quiz': quiz.map((q) => q.toJson()).toList(),
      'iconName': iconName,
      'estimatedReadTime': estimatedReadTime,
    };
  }

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      content: json['content'] ?? '',
      funFact: json['funFact'],
      quiz: (json['quiz'] as List?)
              ?.map((q) => QuizQuestion.fromJson(q))
              .toList() ??
          [],
      iconName: json['iconName'],
      estimatedReadTime: json['estimatedReadTime'] ?? 5,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        content,
        funFact,
        quiz,
        iconName,
        estimatedReadTime,
      ];
}

class QuizQuestion extends Equatable {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String? explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    this.explanation,
  });

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'explanation': explanation,
    };
  }

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      question: json['question'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correctAnswerIndex: json['correctAnswerIndex'] ?? 0,
      explanation: json['explanation'],
    );
  }

  @override
  List<Object?> get props => [question, options, correctAnswerIndex, explanation];
}
