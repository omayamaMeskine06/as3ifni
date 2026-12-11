import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/my_snackbar.dart';
import '../../data/first_aid_translations_ar.dart';
import '../../data/models/first_aid_guide.dart';
import '../../logic/guide_cubit.dart';
import '../widgets/first_aid_colors.dart';
import '../widgets/first_aid_top_bar.dart';
import '../widgets/guide_image.dart';
import '../widgets/call_help_sheet.dart';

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
          final lang = Localizations.localeOf(context).languageCode;
          final name = guide.textFor(lang).title;
          MySnackBar.success(
            context,
            AppLocalizations.of(context)!.firstAid_guideCompleted(name),
          );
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
    final t = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final text = guide.textFor(lang); // words in the current language
    final cubit = context.read<GuideCubit>();

    return BlocBuilder<GuideCubit, GuideState>(
      builder: (context, state) {
        final index = state.index;
        final step = guide.steps[index]; // picture + data
        final stepText = text.steps[index]; // translated words of this step
        final total = guide.steps.length;
        final isLast = index == total - 1;
        final isDark = context.isDark;

        // "Important" box: warm yellow in light mode, a soft amber tint with
        // light amber text in dark mode (so the text stays readable).
        final importantBg = isDark
            ? const Color(0xFFFFB020).withValues(alpha: 0.16)
            : const Color(0xFFFFF1DB);
        final importantText =
            isDark ? const Color(0xFFFFD58A) : const Color(0xFF8A5A00);

        // "What not to do" box: red tint, a bit stronger and with a lighter
        // red text in dark mode.
        final warnBg =
            FirstAidColors.red.withValues(alpha: isDark ? 0.18 : 0.08);
        final warnText =
            isDark ? const Color(0xFFFF8A8F) : FirstAidColors.red;

        final image = GuideImage(guide: guide, step: step, iconSize: 72);

        return Scaffold(
          backgroundColor: context.bg,
          body: SafeArea(
            child: Column(
              children: [
                FirstAidTopBar(title: t.firstAid_guideTitle(text.title)),
                Expanded(
                  child: ListView(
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
                                color: FirstAidColors.red
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(t.guide_highPriority,
                                  style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: FirstAidColors.red)),
                            )
                          else
                            const SizedBox(),
                          ElevatedButton.icon(
                            onPressed: () => showCallHelpSheet(context),
                            icon: const Icon(Icons.call, size: 16),
                            label: Text(t.guide_callHelp),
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
                          Text(t.guide_stepProgress(index + 1, total),
                              style: TextStyle(
                                  fontSize: 12, color: context.muted)),
                          Text('${(((index + 1) / total) * 100).round()}%',
                              style: const TextStyle(
                                  fontSize: 12, color: FirstAidColors.teal)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: (index + 1) / total,
                        color: FirstAidColors.teal,
                        // white track in light mode, visible track in dark
                        backgroundColor:
                            isDark ? context.border : context.card,
                        minHeight: 5,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const SizedBox(height: 16),

                      // Illustration area
                      Container(
                        height: 240,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: guide.color
                              .withValues(alpha: isDark ? 0.22 : 0.12),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Center(
                          // The PNGs have a white background. In dark mode we
                          // give them a rounded white frame so they look
                          // intentional instead of a hard white block.
                          child: isDark
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: ColoredBox(
                                    color: Colors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: image,
                                    ),
                                  ),
                                )
                              : image,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Step dots (Wrap: second line if there are many steps)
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
                                // done = teal, current = strong text color
                                // (dark navy / light grey), next = card color
                                color: i < index
                                    ? FirstAidColors.teal
                                    : i == index
                                        ? context.text
                                        : context.card,
                                // a thin border keeps the "next" dots visible
                                border: i > index
                                    ? Border.all(color: context.border)
                                    : null,
                              ),
                              child: Center(
                                child: i < index
                                    ? const Icon(Icons.check,
                                        size: 14, color: Colors.white)
                                    : Text('${i + 1}',
                                        style: TextStyle(
                                            fontSize: 11,
                                            // opposite of the current dot
                                            color: i == index
                                                ? context.bg
                                                : context.muted)),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // "Do this now" card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: context.card,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.guide_doThisNow,
                                style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: FirstAidColors.teal)),
                            const SizedBox(height: 6),
                            Text(stepText.title,
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: context.text)),
                            const SizedBox(height: 6),
                            Text(stepText.instruction,
                                style: TextStyle(
                                    fontSize: 13, color: context.muted)),
                            if (stepText.importantNote != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: importantBg,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                // label (bold) + the note of this step
                                child: Text.rich(
                                  TextSpan(
                                    style: TextStyle(
                                        fontSize: 12, color: importantText),
                                    children: [
                                      TextSpan(
                                        text: '${t.guide_important}: ',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w700),
                                      ),
                                      TextSpan(text: stepText.importantNote!),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      // What not to do
                      if (stepText.whatNotToDo != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: warnBg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text.rich(
                            TextSpan(
                              style:
                                  TextStyle(fontSize: 12, color: warnText),
                              children: [
                                TextSpan(
                                  text: '${t.guide_whatNotToDo}: ',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700),
                                ),
                                TextSpan(text: stepText.whatNotToDo!),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),

                      // Previous / Next (or Finish)
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: index == 0 ? null : cubit.previous,
                              // arrow_back flips by itself in Arabic
                              icon: const Icon(Icons.arrow_back, size: 16),
                              label: Text(t.common_previous),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: context.text,
                                side: BorderSide(color: context.border),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton.icon(
                              onPressed:
                                  cubit.next, // on the last step, it finishes
                              icon: Icon(
                                  isLast ? Icons.check : Icons.arrow_forward,
                                  size: 16),
                              label: Text(isLast
                                  ? t.common_finish
                                  : t.common_next),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: FirstAidColors.red,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Center(
                        child: Text(
                          t.guide_medicalDisclaimer,
                          textAlign: TextAlign.center,
                          style:
                              TextStyle(fontSize: 10, color: context.muted),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
