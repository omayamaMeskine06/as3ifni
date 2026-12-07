import 'package:flutter/material.dart';
import '../widgets/first_aid_colors.dart';
import 'guide_screen.dart';
import '../../data/first_aid_data.dart';
import '../../data/models/first_aid_guide.dart';
import '../widgets/topic_card.dart';
import 'package:as3ifni/core/widgets/bottom_navigation.dart';
class FirstAidScreen extends StatefulWidget {
  const FirstAidScreen({super.key});

  @override
  State<FirstAidScreen> createState() => _FirstAidScreenState();
}

class _FirstAidScreenState extends State<FirstAidScreen> {
  String _query = '';          // text typed in the search bar
  GuideCategory? _selected;    // null means "All"

  static const _chips = <(String, GuideCategory?)>[
    ('All', null),
    ('Urgent', GuideCategory.urgent),
    ('Injury', GuideCategory.injury),
    ('Basics', GuideCategory.basics),
  ];

  // F1: match the SEARCH text
  bool _matchesSearch(FirstAidGuide g) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return g.title.toLowerCase().contains(q) ||
        g.description.toLowerCase().contains(q);
  }

  // F2: this guide match the selected CATEGORY
  bool _matchesCategory(FirstAidGuide g) {
    if (_selected == null) return true;
    return g.category == _selected;
  }

  List<FirstAidGuide> get _filtered => firstAidGuides
      .where((g) => _matchesSearch(g) && _matchesCategory(g))
      .toList();

  @override
  Widget build(BuildContext context) {
    final guides = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text('First Aid'),
        centerTitle: true,
        backgroundColor: FirstAidColors.background,
        foregroundColor: FirstAidColors.textDark,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Hero card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [FirstAidColors.tealDark, FirstAidColors.teal],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ACT WITH CONFIDENCE',
                    style: TextStyle(color: Colors.white70, fontSize: 10)),
                SizedBox(height: 8),
                Text('First aid, made clear.',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600)),
                SizedBox(height: 4),
                Text('Visual steps for the moments that matter.',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Search bar
          TextField(
            onChanged: (text) => setState(() => _query = text),
            decoration: InputDecoration(
              hintText: 'Search a guide or symptom',
              hintStyle: const TextStyle(
                  fontSize: 13, color: FirstAidColors.textGrey),
              prefixIcon: const Icon(Icons.search,
                  size: 20, color: FirstAidColors.textGrey),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Category chips
          Wrap(
            spacing: 8,
            children: [
              for (final (label, category) in _chips)
                GestureDetector(
                  onTap: () => setState(() => _selected = category),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _selected == category
                          ? FirstAidColors.teal
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _selected == category
                            ? Colors.white
                            : FirstAidColors.textDark,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),

          const Text('What happened?',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: FirstAidColors.textDark)),
          const SizedBox(height: 12),

          if (guides.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text('No guide found',
                    style: TextStyle(color: FirstAidColors.textGrey)),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: guides.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                final guide = guides[index];
                return TopicCard(
                  guide: guide,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GuideScreen(guide: guide),
                      ),
                    );
                  },
                );
              },
            ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
  currentIndex: 1,
  onTap: (index) {
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/');
        break;
      case 1:
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/news');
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