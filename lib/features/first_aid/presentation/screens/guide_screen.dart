import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/my_snackbar.dart';
import '../../data/models/first_aid_guide.dart';
import '../../logic/guide_cubit.dart';
import '../widgets/first_aid_colors.dart';
import '../widgets/guide_image.dart';

/// Creates the Cubit, listens for "finished", then shows the view.
class GuideScreen extends StatelessWidget {
  final FirstAidGuide guide;
  const GuideScreen({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GuideCubit(guide),
      child: BlocListener<GuideCubit, GuideState>(
        // Only react at the moment `finished` turns from false to true.
        listenWhen: (prev, curr) => !prev.finished && curr.finished,
        listener: (context, state) {
          MySnackBar.success(context, '${guide.title} guide completed');
          Navigator.pop(context);
        },
        child: _GuideView(guide: guide),
      ),
    );
  }
}

class _GuideView extends StatelessWidget {
  final FirstAidGuide guide;
  const _GuideView({required this.guide});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuideCubit>();

    return BlocBuilder<GuideCubit, GuideState>(
      builder: (context, state) {
        final index = state.index;
        final step = guide.steps[index];
        final total = guide.steps.length;
        final isLast = index == total - 1;

        return Scaffold(
          appBar: AppBar(
            title: Text('${guide.title} Guide'),
            centerTitle: true,
            backgroundColor: FirstAidColors.background,
            foregroundColor: FirstAidColors.textDark,
            elevation: 0,
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Priority tag + Call help
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (guide.isHighPriority)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: FirstAidColors.red.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text('HIGH PRIORITY',
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: FirstAidColors.red)),
                    )
                  else
                    const SizedBox(),
                  ElevatedButton.icon(
                    onPressed: () {}, // no logic yet
                    icon: const Icon(Icons.call, size: 16),
                    label: const Text('Call help'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: FirstAidColors.red,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Progress
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Step ${index + 1} of $total',
                      style: const TextStyle(
                          fontSize: 12, color: FirstAidColors.textGrey)),
                  Text('${(((index + 1) / total) * 100).round()}%',
                      style: const TextStyle(
                          fontSize: 12, color: FirstAidColors.teal)),
                ],
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: (index + 1) / total,
                color: FirstAidColors.teal,
                backgroundColor: Colors.white,
                minHeight: 5,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 16),

              // Illustration area
              Container(
                height: 240,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: guide.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Center(
                  child: GuideImage(guide: guide, step: step, iconSize: 72),
                ),
              ),
              const SizedBox(height: 14),

              // Step dots (Wrap: goes to a second line if there are many steps)
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (int i = 0; i < total; i++)
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i < index
                            ? FirstAidColors.teal
                            : i == index
                                ? FirstAidColors.textDark
                                : Colors.white,
                      ),
                      child: Center(
                        child: i < index
                            ? const Icon(Icons.check,
                                size: 14, color: Colors.white)
                            : Text('${i + 1}',
                                style: TextStyle(
                                    fontSize: 11,
                                    color: i == index
                                        ? Colors.white
                                        : FirstAidColors.textGrey)),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),

              // "Do this now" card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('DO THIS NOW',
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: FirstAidColors.teal)),
                    const SizedBox(height: 6),
                    Text(step.title,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: FirstAidColors.textDark)),
                    const SizedBox(height: 6),
                    Text(step.instruction,
                        style: const TextStyle(
                            fontSize: 13, color: FirstAidColors.textGrey)),
                    if (step.importantNote != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF1DB),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text('Important: ${step.importantNote}',
                            style: const TextStyle(
                                fontSize: 12, color: Color(0xFF8A5A00))),
                      ),
                    ],
                  ],
                ),
              ),

              // What not to do
              if (step.whatNotToDo != null) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: FirstAidColors.red.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text('What not to do: ${step.whatNotToDo}',
                      style: const TextStyle(
                          fontSize: 12, color: FirstAidColors.red)),
                ),
              ],
              const SizedBox(height: 16),

              // Previous / Next (or Finish)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: index == 0 ? null : cubit.previous,
                      icon: const Icon(Icons.arrow_back, size: 16),
                      label: const Text('Previous'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: cubit.next, // on the last step, it finishes
                      icon: Icon(isLast ? Icons.check : Icons.arrow_forward,
                          size: 16),
                      label: Text(isLast ? 'Finish guide' : 'Next'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: FirstAidColors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'This guide supports, not replaces, professional emergency care.',
                  textAlign: TextAlign.center,
                  style:
                      TextStyle(fontSize: 10, color: FirstAidColors.textGrey),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}