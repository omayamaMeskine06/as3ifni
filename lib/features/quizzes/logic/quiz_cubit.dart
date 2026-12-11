import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/quizzes/data/quiz_data.dart';
import 'quiz_state.dart';
import 'package:as3ifni/features/quizzes/data/quiz_results_db.dart';

class QuizCubit extends Cubit<QuizState>{
    final String category;
    final String level;
    final int count;
    QuizCubit({
        required this.category,
        required this.level,
        required this.count,
    }):super( QuizState(questions:[])){start();}

    void start(){
        final questionSet = quizQuestions.where(
            (q)=> q.category.toLowerCase() == category.toLowerCase() &&
                  q.difficulty.toLowerCase() == level.toLowerCase()).toList()
                    ..shuffle();
        emit(QuizState(questions: questionSet.take(count).toList()));
            
    }

    void select(int i) {
        if (state.submitted) return;
        emit(state.copyWith(selected: i));
        }
    void submit() {
        if (state.selected == null || state.submitted) return;
        final correct = state.selected == state.current.correctIndex;
        emit(state.copyWith(
        submitted: true,
        score: state.score + (correct ? 1 : 0),
        ));
    }
    
    Future<void> next() async  {
        if (!state.submitted) return;
        if (state.index == state.questions.length - 1) {
            try{
                await QuizResultsDB.instance.insertRecord({
                    'category': category,
                    'difficulty': level,
                    'score': state.score,
                    'total': state.questions.length,
                    'taken_at': DateTime.now().toIso8601String(),
                });
            }catch (_) {
            }
        emit(state.copyWith(finished: true));
        } else {
        emit(QuizState(
            questions: state.questions,
            index: state.index + 1,
            score: state.score,
        ));
        }
    }


}