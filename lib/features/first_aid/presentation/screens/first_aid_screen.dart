import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/first_aid_guide.dart';
import '../../logic/first_aid_cubit.dart';
import '../widgets/first_aid_colors.dart';
import '../widgets/first_aid_top_bar.dart';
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

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final cubit = context.read<FirstAidCubit>();

    // label + the category it selects (null = All)
    final chips = <(String, GuideCategory?)>[
      (t.firstAid_chipAll, null),
      (t.firstAid_chipUrgent, GuideCategory.urgent),
      (t.firstAid_chipInjury, GuideCategory.injury),
      (t.firstAid_chipBasics, GuideCategory.basics),
    ];

    return Scaffold(
      backgroundColor: FirstAidColors.background,
      body: SafeArea(
        child: Column(
          children: [
            FirstAidTopBar(title: t.firstAid_title),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Hero card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          FirstAidColors.tealDark,
                          FirstAidColors.teal
                        ],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.firstAid_heroTag,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 10)),
                        const SizedBox(height: 8),
                        Text(t.firstAid_heroTitle,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(t.firstAid_heroSubtitle,
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Search bar: reports the text to the Cubit
                  TextField(
                    onChanged: cubit.search,
                    decoration: InputDecoration(
                      hintText: t.firstAid_searchHint,
                      hintStyle: const TextStyle(
                          fontSize: 13, color: FirstAidColors.textGrey),
                      prefixIcon: const Icon(Icons.search,
                          size: 20, color: FirstAidColors.textGrey),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 0),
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
                              for (final (label, category) in chips)
                                GestureDetector(
                                  onTap: () => cubit.selectCategory(category),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: state.category == category
                                          ? FirstAidColors.teal
                                          : Colors.white,
                                      borderRadius:
                                          BorderRadius.circular(20),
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

                          Text(t.firstAid_whatHappened,
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: FirstAidColors.textDark)),
                          const SizedBox(height: 12),

                          if (state.guides.isEmpty)
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 32),
                              child: Center(
                                child: Text(t.firstAid_noGuide,
                                    style: const TextStyle(
                                        color: FirstAidColors.textGrey)),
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
                                  completed:
                                      state.completedKeys.contains(guide.id),
                                  onTap: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            GuideScreen(guide: guide),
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
            ),
          ],
        ),
      ),
    );
  }
}