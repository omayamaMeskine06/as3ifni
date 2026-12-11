import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/quizzes/logic/quiz_cubit.dart';
import 'package:as3ifni/features/quizzes/logic/quiz_state.dart';

import 'quiz_question_screen.dart';
import 'quiz_results_screen.dart';
import '../../../../l10n/generated/app_localizations.dart';
import 'package:as3ifni/core/widgets/confirmation_dialog.dart';
import 'package:as3ifni/core/models/return_result.dart';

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
      final l10n = AppLocalizations.of(context)!;
      bool shouldLeave = false;
         await showDialog(
            context: context,
            builder: (ctx) => MyConfirmationDialog(
            dialogType: 'confirm',
            title: l10n.quiz_leaveTitle,
            message: l10n.quiz_leaveDescription,
            confirmLabel: l10n.quiz_leaveButton,
            cancelLabel: l10n.quiz_keepGoingButton,
            onConfirm: () async {
              shouldLeave = true;
              return ReturnResult(
                state: true,
                message: 'Leaving quiz',
              );
            },
           
            ),
        );
        if (shouldLeave && context.mounted) {
            Navigator.of(context).pop();
        }
        }

    @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<QuizCubit,QuizState>(
      builder: (context,state){
        final bool inQuiz = state.questions.isNotEmpty && !state.finished;
        final Widget body;
        if (state.questions.isEmpty) {
          body= Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            body: Center(
              child: Text(
                l10n.quiz_noQuestions,
                style: TextStyle(color: Theme.of(context).colorScheme.onSurface, fontSize: 16),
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
