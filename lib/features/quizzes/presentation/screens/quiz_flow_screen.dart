import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/quizzes/logic/quiz_cubit.dart';
import 'package:as3ifni/features/quizzes/logic/quiz_state.dart';
import '../widgets/quiz_colors.dart';
import 'quiz_question_screen.dart';
import 'quiz_results_screen.dart';

class QuizFlowScreen extends StatelessWidget{
        final String category;
        final String level;
        final int number;
        const QuizFlowScreen({super.key,
        required this.category,
        required this.level,
        required this.number,
        });

        @override
        Widget build(BuildContext context) {
          return BlocProvider(
            create: (_)=>  QuizCubit(category: category, level: level, count: number),
            child: const _QuizFlowView(),
          );
}}

class _QuizFlowView extends StatelessWidget{
    const _QuizFlowView();

  
    Future<void> _confirmExit(BuildContext context) async {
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
        if (leave == true && context.mounted) {
            Navigator.of(context).pop();
        }
        }

    @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit,QuizState>(
      builder: (context,state){
        final bool inQuiz = state.questions.isNotEmpty && !state.finished;
        final Widget body;
        if (state.questions.isEmpty) {
          body= const Scaffold(
            backgroundColor: QuizzColors.bg,
            body: Center(
              child: Text(
                'No questions for this quiz yet,coming soon :).',
                style: TextStyle(color: QuizzColors.navy, fontSize: 16),
              ),
            ),
          );
        }else if (state.finished) {
          body= QuizResultsScreen(
              score: state.score,
              total: state.questions.length,
              onRestart: () => context.read<QuizCubit>().start(),
              onBack: () => Navigator.of(context).pop(),
          );
      }
       
   
    else{
    body= QuizQuestionScreen(
      onClose:()=>_confirmExit(context),
    );}

    return PopScope(
    canPop: !inQuiz,
    onPopInvokedWithResult: (didPop, result) {
      if (!didPop) _confirmExit(context);
    },
    child: body,
    );
    
     },
    );
    }
} 
