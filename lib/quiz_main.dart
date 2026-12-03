import 'package:flutter/material.dart';
import 'screens/quizzes/quiz_landing_screen.dart';
import 'screens/quizzes/quiz_question_screen.dart';
import 'data/quiz_data.dart';
import 'screens/quizzes/quiz_flow_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home:const QuizLandingScreen(),
        /*QuizQuestionScreen(
        question: quizQuestions[0],
        number: 1,
        total: 5,
        onNext:(isCorrect){},
      ),*/
        
    );


  }
  }