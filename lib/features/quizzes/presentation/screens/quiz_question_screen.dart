import 'package:flutter/material.dart';
import '../widgets/quiz_colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/quizzes/logic/quiz_cubit.dart';
import 'package:as3ifni/features/quizzes/data/models/quiz_question.dart';
import '../../../../l10n/generated/app_localizations.dart';


class QuizQuestionScreen extends StatelessWidget{
  
    final VoidCallback? onClose;

    
    const QuizQuestionScreen({super.key,this.onClose });
   
    @override
    Widget build(BuildContext context) {
        //get the current app theme
        final theme = Theme.of(context);
        final colors = theme.colorScheme;
        final cubit = context.read<QuizCubit>();
        final state =context.watch<QuizCubit>().state;
        final question = state.current;
        final number = state.index+1;
        final total = state.questions.length;
        final submitted=state.submitted;
        final selectIndex=state.selected;
        final l10n = AppLocalizations.of(context)!;

        return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
            child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                            
                            Row(
                                children: [
                                    if (onClose != null)
                                    GestureDetector(
                                        onTap: onClose,
                                        child: Padding(
                                        padding: EdgeInsets.only(right: 8),
                                        child: Icon(Icons.close, size: 20,color: colors.onSurface),
                                        ),
                                    ),
                                    Text(
                                    l10n.quiz_questionCount(number, total),
                                    style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12),
                                    ),
                                ],
                                ),
                            Text(
                            switch (question.difficulty.toLowerCase()) {
                                    'beginner' => l10n.quiz_beginner,
                                    'intermediate' => l10n.quiz_intermediate,
                                    'advanced' => l10n.quiz_advanced,
                                    _ => question.difficulty,
                                    },
                            style: TextStyle(
                                color: colors.secondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                            ),
                            ),
                        ],
                        ),
                    SizedBox(height: 8),
                    ClipRRect/*for the rounded in linearpb*/(
                        borderRadius:BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                            value:number/total,
                            minHeight: 8,
                            backgroundColor: colors.surfaceContainerHighest,
                            color: colors.secondary,
                        ), 
                    ),
                    SizedBox(height: 20),

                    Expanded(
                    child: SingleChildScrollView(
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Container(
                        width: double.infinity,
                        height: 160,
                        decoration: BoxDecoration(
                            color: QuizzColors.mint,
                            borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                            Icon(Icons.shield_outlined, color: QuizzColors.teal, size: 45),
                            SizedBox(height: 6),
                            Text(
                                l10n.quiz_safetyFirst,
                                style: TextStyle(
                                color: Colors.red,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                ),
                            ),
                            ],
                        ),
                        ),
                        SizedBox(height: 6),
                        Text(
                            _categoryLabel(question.category, l10n).toUpperCase(),
                            style: TextStyle(
                                color: colors.secondary,
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                            ),
                            ),
                        SizedBox(height: 6),

                        Text(
                            question.question,
                            style:  TextStyle(
                            color: colors.onSurface,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            ),
                            ),
                            SizedBox(height:20),
                            for(int i=0;i<question.options.length;i++)
                            Padding(
                                padding: EdgeInsets.only(bottom: 12),
                                
                                child:_Options(letter:'ABCD'[i],
                                content:question.options[i],
                                isSelected: selectIndex==i,
                                // How this tile should look: normal, green ✓ (correct), or coral ✗ (wrong).
                                // _resultFor decides it from the question, the tile number, the user's pick, and whether Submit was pressed.
                                result: _resultFor(question,i,selectIndex,submitted),
                                // After Submit the tile is locked (null = tap does nothing).
                                // Before Submit, tapping tells the Cubit "the user picked tile i", and the screen redraws.
                                onTap:submitted?null:()=>cubit.select(i),
                                //it was :(){setState((){selectIndex=i;});},),

                            ),),
                            if (submitted)
                                Container(
                                    width: double.infinity,
                                    margin: const EdgeInsets.only(bottom: 12),
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                    color: selectIndex == question.correctIndex
                                        ? const Color(0xFFDDF3EF)
                                        : const Color(0xFFFFE3E5),
                                    borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text(
                                    selectIndex == question.correctIndex
                                        ? l10n.quiz_correctFeedback
                                        : l10n.quiz_incorrectFeedback(question.options[question.correctIndex]),
                                    style: const TextStyle(
                                        color: QuizzColors.navy,
                                        fontWeight: FontWeight.w600,
                                    ),
                                    ),
                                ),
                                ],
                                ),
                            ),
                            ),
                                SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                    onPressed: selectIndex == null
                                        ? null
                                        : () {
                                            if (!submitted) {
                                            cubit.submit();
                                            } else {
                                            cubit.next();
                                            }
                                        },
                                    style: ElevatedButton.styleFrom(
                                    backgroundColor: QuizzColors.coral,
                                    foregroundColor: Colors.white,
                                    disabledBackgroundColor: QuizzColors.coral.withValues(alpha: 0.4),
                                    disabledForegroundColor: Colors.white,
                                    minimumSize: const Size.fromHeight(52),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                    ),
                                    ),
                                    child: Text(
                                    !submitted
                                        ? l10n.quiz_submitAnswer
                                        : (number == total ? 	l10n.quiz_viewResults : l10n.quiz_nextQuestion),
                                    style: const TextStyle(fontWeight: FontWeight.w700),
                                    ),
                                ),
                                ),
                                SizedBox(height:6),

                ],
            ),
            ),
        ),
        );
    }
}
 OptionResult _resultFor(
    QuizQuestion question,
    int i,
    int? selectIndex,
    bool submitted,
    ) {
        if (!submitted) return OptionResult.none;
        if (i == question.correctIndex) return OptionResult.correct;
        if (i == selectIndex) return OptionResult.wrong;
        return OptionResult.none;
    }
    String _categoryLabel(String category, AppLocalizations l10n) {
        switch (category.toLowerCase()) {
            case 'general first aid':
            return l10n.quiz_generalFirstAid;
            case 'emergency situations':
            return l10n.quiz_emergencySituations;
            case 'burns & injuries':
            return l10n.quiz_burnsInjuries;
            case 'cpr & choking':
            return l10n.quiz_cprChoking;
            case 'fire safety':
            return l10n.quiz_fireSafety;
            case 'public safety':
            return l10n.quiz_publicSafety;
            default:
            return category;
        }
        }
enum OptionResult { none, correct, wrong }
class   _Options extends StatelessWidget{
    final String letter;
    final String content;
    final bool isSelected;
    final OptionResult result;
    final VoidCallback? onTap;
    const _Options({
    required this.letter,
    required this.content,
    required this.isSelected,
    required this.result,
    required this.onTap,
    });
    @override
    Widget build(BuildContext context){
        
        final colors = Theme.of(context).colorScheme;
        const green = Color(0xFF2E9E6B);

        final Color accent = switch (result) {
        OptionResult.correct => green,
        OptionResult.wrong => QuizzColors.coral,
        OptionResult.none => isSelected ? QuizzColors.teal : QuizzColors.grayish,
        };
        

        return GestureDetector( 
        onTap:onTap,
        child: Container(
            decoration: BoxDecoration(         
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: accent, width: 2),        ),
            padding :EdgeInsets.all(10),
            child:Row(
                children:[
                    Container(
                        width: 35,
                        height: 35,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color:accent,
                            borderRadius: BorderRadius.circular(8),
                        ),
                        child:switch (result) {
                        OptionResult.correct =>
                           Icon(Icons.check, color: colors.surface, size: 20),
                        OptionResult.wrong =>
                           Icon(Icons.close, color: colors.surface, size: 20),
                        OptionResult.none => Text(
                            letter,
                            style: TextStyle(
                                fontWeight:FontWeight.w800,
                                color:isSelected?Colors.white: QuizzColors.navy,
                            ),
                        ),},
                    ),
                    SizedBox(width:12),
                    Expanded(
                        child:Text(
                            content,
                            style: TextStyle(
                            color: colors.onSurface,
                            fontSize:13,
                            fontWeight:FontWeight.w500,),
                        ),
                    ),

                ],

            ),
        ),);
    }
}