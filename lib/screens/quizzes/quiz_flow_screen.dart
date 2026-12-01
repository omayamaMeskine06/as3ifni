import 'package:flutter/material.dart';
import '../../data/quiz_data.dart';
import '../../models/quiz_question.dart';
import 'quiz_colors.dart';
import 'quiz_question_screen.dart';
import 'quiz_results_screen.dart';

class QuizFlowScreen extends StatefulWidget{
        final String category;
        final String level;
        final int number;
        const QuizFlowScreen({super.key,
        required this.category,
        required this.level,
        required this.number,
        });

        @override
        State<QuizFlowScreen> createState() => _QuizFlowScreenState();
}

class _QuizFlowScreenState extends State<QuizFlowScreen>{
    late List<QuizQuestion> _picked;
    int _index =0;
    int _score = 0;
    bool _finished = false;
    void _start(){
        final set = quizQuestions.where((q)=>
        q.category.toLowerCase()==widget.category.toLowerCase()
        && q.difficulty.toLowerCase()==widget.level.toLowerCase()
        ).toList()..shuffle();
        _picked=set.take(widget.number).toList();
        _index=0;
        _score = 0;
        _finished = false;

    }
    void _onNext(bool isCorrect){
        setState((){
         if(isCorrect)_score++;
         if(_index == _picked.length - 1)_finished=true;
         else _index++;
        });
    }
    @override 
    initState(){
        super.initState();
        _start();
        
    }

    @override
  Widget build(BuildContext context) {
    if (_picked.isEmpty) {
      return const Scaffold(
        backgroundColor: QuizzColors.bg,
        body: Center(
          child: Text(
            'No questions for this quiz yet,coming soon :).',
            style: TextStyle(color: QuizzColors.navy, fontSize: 16),
          ),
        ),
      );
    }
    if (_finished) {
        return QuizResultsScreen(
            score: _score,
            total: _picked.length,
            onRestart: () => setState(_start),
            onBack: () => Navigator.of(context).pop(),
        );
    }
    return QuizQuestionScreen(
      key: ValueKey(_index),
      question: _picked[_index],
      number: _index + 1,
      total: _picked.length,
      onNext: _onNext,
    );
    
    
    }
} 
