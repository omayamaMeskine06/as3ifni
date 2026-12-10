import 'package:flutter/material.dart';
import '../widgets/quiz_colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/quizzes/logic/quiz_cubit.dart';
import 'package:as3ifni/features/quizzes/data/models/quiz_question.dart';

class QuizQuestionScreen extends StatelessWidget{
  
    final VoidCallback? onClose;

    
    const QuizQuestionScreen({super.key,this.onClose });
   
    @override
    Widget build(BuildContext context) {
        final cubit = context.read<QuizCubit>();
        final state =context.watch<QuizCubit>().state;
        final question = state.current;
        final number = state.index+1;
        final total = state.questions.length;
        final submitted=state.submitted;
        final selectIndex=state.selected;

        return Scaffold(
        backgroundColor: QuizzColors.bg,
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
                                        child: const Padding(
                                        padding: EdgeInsets.only(right: 8),
                                        child: Icon(Icons.close, size: 20, color: QuizzColors.navy),
                                        ),
                                    ),
                                    Text(
                                    'Question $number of $total',
                                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                                    ),
                                ],
                                ),
                            Text(
                            question.difficulty,
                            style: const TextStyle(
                                color: QuizzColors.teal,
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
                            backgroundColor: QuizzColors.grayish,
                            color: QuizzColors.teal,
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
                        child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                            Icon(Icons.shield_outlined, color: QuizzColors.teal, size: 45),
                            SizedBox(height: 6),
                            Text(
                                'Safety first',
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
                            question.category.toUpperCase(),
                            style: const TextStyle(
                                color: QuizzColors.teal,
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                            ),
                            ),
                        SizedBox(height: 6),

                        Text(
                            question.question,
                            style: const TextStyle(
                            color: QuizzColors.navy,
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
                                        ? 'Correct! Well done.'
                                        : 'Not quite, your answer is WRONG :(. Correct answer: ${question.options[question.correctIndex]}',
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
                                        ? 'Submit answer'
                                        : (number == total ? 'See results' : 'Next question'),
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
            color: Colors.white,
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
                        const Icon(Icons.check, color: Colors.white, size: 20),
                        OptionResult.wrong =>
                        const Icon(Icons.close, color: Colors.white, size: 20),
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
                            style:const TextStyle(
                            color:QuizzColors.navy,
                            fontSize:13,
                            fontWeight:FontWeight.w500,),
                        ),
                    ),

                ],

            ),
        ),);
    }
}