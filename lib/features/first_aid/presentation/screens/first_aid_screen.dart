import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/first_aid_guide.dart';
import '../../logic/first_aid_cubit.dart';
import '../widgets/first_aid_colors.dart';
import '../widgets/topic_card.dart';
import 'guide_screen.dart';

/// Creates the Cubit for this screen, then shows the view.
class FirstAidScreen extends StatelessWidget {
  const FirstAidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FirstAidCubit()..loadCompleted(),
      child: const _FirstAidView(),
    );
  }
}

class _FirstAidView extends StatelessWidget {
  const _FirstAidView();

  static const _chips = <(String, GuideCategory?)>[
    ('All', null),
    ('Urgent', GuideCategory.urgent),
    ('Injury', GuideCategory.injury),
    ('Basics', GuideCategory.basics),
  ];

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FirstAidCubit>();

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

          // Search bar: reports the text to the Cubit
          TextField(
            onChanged: cubit.search,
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

          // Everything below redraws when the Cubit emits a new state
          BlocBuilder<FirstAidCubit, FirstAidState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category chips
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final (label, category) in _chips)
                        GestureDetector(
                          onTap: () => cubit.selectCategory(category),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: state.category == category
                                  ? FirstAidColors.teal
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              label,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: state.category == category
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

                  if (state.guides.isEmpty)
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
                      itemCount: state.guides.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.85,
                      ),
                      itemBuilder: (context, index) {
                        final guide = state.guides[index];
                        return TopicCard(
                          guide: guide,
                          completed: state.completedKeys.contains(guide.id),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GuideScreen(guide: guide),
                              ),
                            );
                            // Back on the list: refresh the Done ticks.
                            cubit.loadCompleted();
                          },
                        );
                      },
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}