import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/quizzes/data/quiz_results_db.dart';
import 'package:as3ifni/features/quizzes/data/quiz_data.dart';

class QuizHomeCubit extends Cubit<double> {
  QuizHomeCubit() : super(0) {
    load();
  }

  Future<void> load() async {
    try {
      final value = await QuizResultsDB.instance.mastery();
      // isClosed is built in (from BlocBase): true if this Cubit was closed(we left screnn) while we waited.
      // Emitting after close would throw an error, so stop here instead.
      if (isClosed) return;
      emit(value);
    } catch (_) {
      if (isClosed) return;
      emit(0);
    }
  }

    int questionCount(String category, String difficulty, int limit) {
        final available = quizQuestions.where((q) =>
            q.category.toLowerCase() == category.toLowerCase() &&
            q.difficulty.toLowerCase() == difficulty.toLowerCase()
        ).length;

        return available < limit ? available : limit;
        }
}