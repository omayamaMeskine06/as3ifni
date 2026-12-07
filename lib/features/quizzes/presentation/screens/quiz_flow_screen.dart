import 'package:flutter/material.dart';
import '../../data/quiz_data.dart';
import '../../data/models/quiz_question.dart';
import '../widgets/quiz_colors.dart';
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
         if(isCorrect){_score++;}
         if(_index == _picked.length - 1){_finished=true;}
         else {_index++;}
        });
    }
    @override 
    initState(){
        super.initState();
        _start();
        
    }
    Future<void> _confirmExit() async {
        final leave = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
            title: const Text('Leave quiz?'),
            content: const Text('Your progress in this quiz will be lost.'),
            actions: [
                TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Keep going'),
                ),
                TextButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Leave'),
                ),
            ],
            ),
        );
        if (leave == true && mounted) {
            Navigator.of(context).pop();
        }
        }

    @override
  Widget build(BuildContext context) {
    final bool inQuiz = _picked.isNotEmpty && !_finished;
    final Widget body;
    if (_picked.isEmpty) {
      body= const Scaffold(
        backgroundColor: QuizzColors.bg,
        body: Center(
          child: Text(
            'No questions for this quiz yet,coming soon :).',
            style: TextStyle(color: QuizzColors.navy, fontSize: 16),
          ),
        ),
      );
    }
    else if (_finished) {
        body= QuizResultsScreen(
            score: _score,
            total: _picked.length,
            onRestart: () => setState(_start),
            onBack: () => Navigator.of(context).pop(),
        );
    }else{
    body= QuizQuestionScreen(
      key: ValueKey(_index),
      question: _picked[_index],
      number: _index + 1,
      total: _picked.length,
      onNext: _onNext,
      onClose:_confirmExit,
    );}
    return PopScope(
    canPop: !inQuiz,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop) _confirmExit();
    },
    child: body,
    );
    
    
    }
} 
