import 'package:flutter/material.dart';
import 'quiz_colors.dart';
import '../../data/quiz_categories.dart';
import '../../models/quiz_category.dart';
import '../../data/mastery_levels.dart';
import 'quiz_flow_screen.dart';


class QuizLandingScreen extends StatefulWidget {
  const QuizLandingScreen({super.key});

  @override
  State<QuizLandingScreen> createState() => _QuizLandingScreenState();
}


class _QuizLandingScreenState extends State<QuizLandingScreen> {
    String selectedDifficulty='Beginner';
    int numbertoShow=5;
    

    @override
    Widget build (BuildContext context){
        return Scaffold(
            backgroundColor:QuizzColors.bg,
            body:SafeArea(
                child:SingleChildScrollView(
                child:Padding(
                    padding :const EdgeInsets.all(20),
                    child:Column(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        children:[
                            Text('LEARN BY DOING',
                            style: TextStyle(
                                color:QuizzColors.teal,
                                fontSize:11,
                                fontWeight: FontWeight.w800,
                            ),),
                            SizedBox(height:6),
                            Text('Train your emergency instincts',
                            style: TextStyle(
                                color:QuizzColors.navy,
                                fontSize:26,
                            ),
                            ),
                            SizedBox(height: 6),
                            Text('Short quizzes, clear explanations, and progress you can see.',
                            style: TextStyle(
                                color:Colors.grey.shade600,
                                fontSize:13,
                            ),
                            ),
                            SizedBox(height:18),
                            const _ProgressCard(percent: 0.68),
                            SizedBox(height: 18),
                            _Difficulty(
                                selected:selectedDifficulty,
                                onChanged: (value){
                                    setState((){selectedDifficulty=value;});
                                    
                                },
                            ),
                            SizedBox(height: 16),
                            AnimatedSwitcher(
                                duration: const Duration(milliseconds: 350),
                                layoutBuilder: (current, previous) => Stack(
                                alignment: Alignment.topCenter,
                                children: [...previous, if (current != null) current],
                                ),
                                                               
                                switchInCurve: Curves.easeOutCubic,
                                switchOutCurve: Curves.easeInCubic,
                                transitionBuilder: (child, animation) {
                                return FadeTransition(opacity: animation, child: child);
                                },
                            child: GridView.builder(
                                key: ValueKey(selectedDifficulty),
                                physics : const NeverScrollableScrollPhysics(),
                                gridDelegate:/*how the cells are arranged*/  
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                      //fixed number of equally sized tiles along the cross axis
                                    crossAxisCount: 2,     //2columns
                                    mainAxisSpacing: 12,   
                                    crossAxisSpacing: 12, 
                                    mainAxisExtent: 140,   //fixed h of each
                                    ), 
                                shrinkWrap: true, //grid it as tall as its content only:)only what it needs
                                itemCount:categories.length,
                                itemBuilder:(context, i )=>_CategoryCard(
                                    category:categories[i],
                                    onTap:(){
                                        Navigator.of(context).push(MaterialPageRoute(
                                            builder: (_)=>QuizFlowScreen(
                                                category: categories[i].title,
                                                level: selectedDifficulty,
                                                number:numbertoShow,
                                            ),
                                        ),);
                                    },
                                ),
                            ),),

                        ],
                    ),
                ),
            ),),
        );
    }
    
}



class _ProgressCard extends StatelessWidget{
    final double percent;
    const _ProgressCard({super.key,required this.percent});
    @override
    Widget build(BuildContext context){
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
                                Text('mastery',
                                style: TextStyle(
                                color: Colors.grey,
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
                            'YOUR PROGRESS',
                            style: TextStyle(color: QuizzColors.teal, fontSize: 10),
                            ),
                            SizedBox(height: 5),
                            Text(
                            levelName(percent),
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                            ),
                            ),
                            SizedBox(height: 5),
                            Text(
                            next == null? 'You reached the top level!'
                                :'Keep going to reach $next!',
                            style: TextStyle(color: Colors.white70, fontSize: 11),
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
        const levels= ['Beginner','Intermediate','Advanced'];
        return Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
                color: QuizzColors.grayish,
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
                                        color:level==selected?Colors.white:Colors.white.withValues(alpha: 0),
                                        borderRadius:BorderRadius.circular(11),
                                    ),
                                    child:Text(
                                        '$level',
                                    style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,  
                                            color: level==selected?QuizzColors.teal:Colors.grey.shade600,
                                                ),
                                 ),
                        

                    ),),),
                ],
            ),
        );
    }

}
class _CategoryCard extends StatelessWidget {
  final QuizCategory category;
  final VoidCallback onTap;
  const _CategoryCard({required this.category, required this.onTap});
  
  @override
    Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: category.color,
                borderRadius: BorderRadius.circular(20),
            ),
            child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Icon(category.icon ,color:QuizzColors.navy ,size:22),
                const Spacer(),
                 Text(
                    category.title,
                    style: const TextStyle(
                    color: QuizzColors.navy,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    ),
                ),
                const SizedBox(height: 2),
                Text(
                    '5 questions',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
                ),
                const SizedBox(height: 8),
                const Row(
                    children: [
                    Text(
                        'Start',
                        style: TextStyle(
                        color: QuizzColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 14, color: QuizzColors.navy),
                    ],
              ),

                ],
        
        ),),);
  }
  }