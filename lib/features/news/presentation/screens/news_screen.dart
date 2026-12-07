
import 'package:flutter/material.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/core/widgets/bottom_navigation.dart';
import 'package:as3ifni/features/news/presentation/widgets/news_section.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'News',
              onBack: () {
                Navigator.pushReplacementNamed(context, '/');
              },
            ),

            const Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: NewsSection(),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavBar(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/');
              break;

            case 1:
              Navigator.pushReplacementNamed(context, '/first-aid');

            case 2:
              // Already on News.
              break;

            case 3:
              Navigator.pushReplacementNamed(context, '/settings');
              break;
          }
        },
      ),
    );
  }
}
