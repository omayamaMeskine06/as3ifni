import 'package:flutter/material.dart';
import '../widgets/home_header.dart';
import '../widgets/welcome_section.dart';
import 'package:as3ifni/features/home/presentation/widgets/sos_button.dart';
import 'package:as3ifni/features/sos/presentation/screens/sos_screen.dart';
 import '../widgets/emergency_siren.dart';
 import '../widgets/feature_grid.dart';
 import 'package:as3ifni/core/widgets/bottom_navigation.dart';
 import 'dart:async';
import '../../../news/presentation/widgets/news_section.dart';
import 'package:as3ifni/core/theme/app_palette.dart';


class HomeScreen extends StatefulWidget{
const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

}
class _HomeScreenState extends State<HomeScreen>{
  //sos vars, overrides
 
  bool hasFirstTap = false;
  Timer? sosTimer;
 
 @override
  void dispose() {
    sosTimer?.cancel();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        
        child: ListView(
          
          children:  [
            // Header
            HomeHeader(),
            //Welcome Text
            WelcomeSection(),
            //Sos button
            SOSButton(hasFirstTap:hasFirstTap,
            onTap: handleSOSTap),
            EmergencySiren(),
            FeatureGrid(),
            NewsSection(),
          ],
        ),
      ),
       bottomNavigationBar: BottomNavBar(
          currentIndex: 0,
          onTap: (index) {
            switch (index) {
              case 0:
                break;

              
               case 1:
               Navigator.pushReplacementNamed(context, '/first-aid');
               break;
                

              case 2:
              Navigator.pushReplacementNamed(context, '/news');
                // News — connect when its screen is ready.
                break;

              case 3:
                Navigator.pushReplacementNamed(context, '/settings');
                break;
            }
          },
        ),
    );
  }
  //sos logic handler 
  void handleSOSTap(){
      if (!hasFirstTap) {
      // FIRST TAP

      setState(() {
        hasFirstTap = true;
      });

      // Cancel any previous timer
      sosTimer?.cancel();

      // Start a new 2-second timer
      sosTimer = Timer(const Duration(seconds: 3), () {
        setState(() {
          hasFirstTap = false;
        });
      });

    } else {
      // SECOND TAP

      // Cancel the countdown
      sosTimer?.cancel();

      setState(() {
        hasFirstTap = false;
      });

      // Navigate to SOS screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SOSScreen(),
        ),
      );
    }
  }
}