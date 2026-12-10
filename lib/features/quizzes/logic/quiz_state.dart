import 'package:as3ifni/features/quizzes/data/models/quiz_question.dart';

class QuizState {
  final List<QuizQuestion> questions;
  final int index;
  final int score;
  final int? selected;
  final bool submitted;
  final bool finished;

  const QuizState({
    required this.questions,
    this.index = 0,
    this.score = 0,
    this.selected,
    this.submitted = false,
    this.finished = false,
  });

  QuizQuestion get current => questions[index];

  QuizState copyWith({
    int? score,
    int? selected,
    bool? submitted,
    bool? finished,
  }) {
    return QuizState(
      questions: questions,
      index: index,
      score: score ?? this.score,
      selected: selected ?? this.selected,
      submitted: submitted ?? this.submitted,
      finished: finished ?? this.finished,
    );
  }
}