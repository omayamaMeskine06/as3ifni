import 'package:flutter/material.dart';
import '../widgets/quiz_colors.dart';
import '../../data/quiz_categories.dart';
import '../../data/models/quiz_category.dart';
import '../../data/mastery_levels.dart';
import 'quiz_flow_screen.dart';
import '../../../../core/widgets/app_top_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/quizzes/logic/quiz_home_cubit.dart';
import '../../../../l10n/generated/app_localizations.dart';
import 'package:as3ifni/core/theme/app_theme.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/core/theme/feature_palette.dart';
class QuizLandingScreen extends StatefulWidget {
  const QuizLandingScreen({super.key});

  @override
  State<QuizLandingScreen> createState() => _QuizLandingScreenState();
}


class _QuizLandingScreenState extends State<QuizLandingScreen> {
    String selectedDifficulty='Beginner';
    int numbertoShow=5;
    final QuizHomeCubit _home = QuizHomeCubit();

  @override
  void dispose() {
    _home.close();
    super.dispose();
  }

    @override
Widget build(BuildContext context) {
  //the current app theme(retrieve from material app)
  final theme = Theme.of(context);
  //Get the colors defined by the current theme
  final colors = theme.colorScheme;
  final l10n = AppLocalizations.of(context)!;
  return SafeArea(
    child: Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(64),
        child: AppTopBar(title: 'Knowledge Quizez'),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.quiz_eyebrow,
                style: TextStyle(
                  color: colors.secondary,// Get the teal color from home theme
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 6),
              Text(
                l10n.quiz_title,
                style: TextStyle(
                  color: colors.onSurface,// Use the text color from the current app theme
                  fontSize: 26,
                ),
              ),
              SizedBox(height: 6),
              Text(
                l10n.quiz_description,
                style: TextStyle(
                  color: colors.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
              SizedBox(height: 18),
              BlocBuilder<QuizHomeCubit,double>(
                bloc:_home,
                builder:(context,percent)=> _ProgressCard(percent:percent),
              ),
              SizedBox(height: 18),
              _Difficulty(
                selected: selectedDifficulty,
                onChanged: (value) {
                  setState(() {
                    selectedDifficulty = value;
                  });
                },
              ),
              SizedBox(height: 16),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                layoutBuilder: (current, previous) => Stack(
                  alignment: Alignment.topCenter,
                  children: [...previous, ? current],
                ),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: child,
                  );
                },
                child: GridView.builder(
                  key: ValueKey(selectedDifficulty),
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    mainAxisExtent: 147,
                  ),
                  shrinkWrap: true,
                  itemCount: categories.length,
                  itemBuilder: (context, i) => _CategoryCard(
                    category: categories[i],
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => QuizFlowScreen(
                            category: categories[i].title,
                            level: selectedDifficulty,
                            number: numbertoShow,
                          ),
                        ),
                      ).then((_)=> _home.load()); //runs when the quiz screen closes
                      //after returning from a quiz, reload the mastery value
                    },
                    questionCount: _home.questionCount(
                        categories[i].title,
                        selectedDifficulty,
                        numbertoShow,
                      ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
    
}



class _ProgressCard extends StatelessWidget{
    final double percent;
const _ProgressCard({required this.percent});
    @override
    Widget build(BuildContext context){
       final l10n = AppLocalizations.of(context)!;
      final next = nextLevelName(percent);
        return Container(
            padding:const EdgeInsets.all(20),
            decoration:BoxDecoration(
                color:QuizzColors.navy,
                borderRadius:BorderRadius.circular(20),
            ),
            child:Row(
                children:[
                    SizedBox(
                        height:70,
                        width:70,
                        child:Stack(
                            alignment: Alignment.center,
                            children:[
                               SizedBox.expand(
                                child: CircularProgressIndicator(
                                    value: percent,
                                    strokeWidth: 6,
                                    backgroundColor: Colors.white24,
                                    color: QuizzColors.teal,
                                ),
                                ),
                                Column(
                                    mainAxisAlignment:MainAxisAlignment.center,
                                    children:[
                                Text('${(percent * 100).round()}%',
                                style: TextStyle(
                                color: Colors.white,
                                fontSize:21,
                                fontWeight: FontWeight.w800,),),
                                Text(	l10n.quiz_mastery,
                                style: TextStyle(
                                color: Colors.white70,
                                fontWeight: FontWeight.w500,
                                fontSize:7,),),
                                ],),
                                
                            ],
                        ),
                    ),

                const SizedBox(width: 16),
                Expanded(
                    child:Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                            Text(
                            l10n.quiz_yourProgress,
                            style: TextStyle(color: QuizzColors.teal, fontSize: 10),
                            ),
                            SizedBox(height: 5),
                            Text(
                            levelName(percent),
                            style: TextStyle(
                                color: QuizzColors.teal,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                            ),
                            ),
                            SizedBox(height: 5),
                            Text(
                                next == null
                                    ? l10n.quiz_topLevelReached
                                    : l10n.quiz_keepGoing(next),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                        ],
                    ),),
                   
                    ],
            ),
        );
    }
}

class _Difficulty extends StatelessWidget {
  
    
    final String selected;
    final ValueChanged<String> onChanged;//onchanged in the gestureD expects ValueChanged<String>

    const _Difficulty({required this.selected,required this.onChanged});
    @override
    Widget build(BuildContext context){
      final colors = Theme.of(context).colorScheme;
      final l10n = AppLocalizations.of(context)!;
        const levels = ['Beginner', 'Intermediate', 'Advanced'];
        final labels = {
          'Beginner': l10n.quiz_beginner,
          'Intermediate': l10n.quiz_intermediate,
          'Advanced': l10n.quiz_advanced,
        };
        return Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(14),
            ),
            child:Row(
                children:[
                    for (final level in levels)
                         Expanded(
                            child: GestureDetector(
                   
                                 onTap:()=>onChanged(level),
                                 child:AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    curve: Curves.easeInOut,
                                    padding: const EdgeInsets.symmetric(vertical: 10),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color:level==selected?colors.surface:Colors.white.withValues(alpha: 0),
                                        borderRadius:BorderRadius.circular(11),
                                    ),
                                    child:Text(
                                        labels[level]!,
                                    style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,  
                                            color: level==selected?colors.secondary:colors.onSurfaceVariant,
                                                ),
                                 ),
                        

                    ),),),
                ],
            ),
        );
    }

}
class _CategoryCard extends StatelessWidget {
  final int questionCount;
  final QuizCategory category;
  final VoidCallback onTap;
  const _CategoryCard({required this.category, required this.onTap,required this.questionCount});
  
  String _localizedCategory(AppLocalizations l10n) {
    switch (category.title.toLowerCase()) {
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
        return category.title;
    }
  }
  @override
    Widget build(BuildContext context) {
      final l10n = AppLocalizations.of(context)!;
    final isDark = context.isDark;

    final accent = switch (category.title) {
      'General First Aid' || 'Fire Safety' =>
        FeaturePalette.firstAidAccent,
      'Emergency Situations' || 'Public Safety' =>
        FeaturePalette.emergencyAccent,
      'Burns & Injuries' => FeaturePalette.quizAccent,
      'CPR & Choking' => FeaturePalette.contactsAccent,
      _ => Theme.of(context).colorScheme.primary,
    };

    final background = isDark
        ? Color.alphaBlend(
            accent.withValues(alpha: 0.12),
            context.card,
          )
        : category.color;
    return GestureDetector(
        onTap: onTap,
        child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(20),
            ),
            child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Icon(category.icon ,color:accent ,size:22),
                const SizedBox(height: 10),
                 Text(
                    _localizedCategory(l10n),
                    style: TextStyle(
                    color: context.text,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    ),
                ),
                const SizedBox(height: 5),
                Text(
                    l10n.quiz_questionsCount(questionCount),
                    style: TextStyle(color:context.muted, fontSize: 10),
                ),
                const Spacer(),
                Row(
                    children: [
                    Text(
                        l10n.quiz_start,
                        style: TextStyle(
                        color: accent,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 14, color: accent),
                    ],
              ),

                ],
        
        ),),);
  }
  }