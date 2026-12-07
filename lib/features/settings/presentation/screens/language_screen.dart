
import 'package:flutter/material.dart';

import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/settings/logic/locale_cubit.dart';
import 'package:as3ifni/core/theme/app_theme.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  late String _selectedLanguage;

  @override
  void initState() {
    super.initState();
    _selectedLanguage = context.read<LocaleCubit>().state.languageCode;
  }

  Future<void> _applyLanguage() async {
    await context.read<LocaleCubit>().setLocale(Locale(_selectedLanguage));

    if (!mounted) return;

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor = Theme.of(context).scaffoldBackgroundColor;
    
    final textColor = Theme.of(context).colorScheme.onSurface;
    final mutedColor = isDark
        ? AppTheme.darkMutedText
        : AppTheme.mutedText;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(title: l10n.settings_language),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Language illustration
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryTeal.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Icon(
                        Icons.translate_rounded,
                        size: 36,
                        color: AppTheme.secondaryTeal,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      l10n.language_title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      l10n.language_description,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: mutedColor,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // English option
                    _LanguageOption(
                      title: l10n.language_english,
                      subtitle: l10n.language_englishDirection,
                      languageCode: 'en',
                      selectedLanguage: _selectedLanguage,
                      onTap: () {
                        setState(() {
                          _selectedLanguage = 'en';
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    // Arabic option
                    _LanguageOption(
                      title: l10n.language_arabic,
                      subtitle: l10n.language_arabicDirection,
                      languageCode: 'ar',
                      selectedLanguage: _selectedLanguage,
                      onTap: () {
                        setState(() {
                          _selectedLanguage = 'ar';
                        });
                      },
                    ),

                    const SizedBox(height: 36),

                    // Apply button
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _applyLanguage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.secondaryTeal,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          l10n.language_apply,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.title,
    required this.subtitle,
    required this.languageCode,
    required this.selectedLanguage,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String languageCode;
  final String selectedLanguage;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedLanguage == languageCode;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? AppTheme.secondaryTeal
                  : (isDark
                      ? AppTheme.darkBorder
                      : AppTheme.border),
              width: isSelected ? 1.8 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? AppTheme.darkMutedText
                            : AppTheme.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? AppTheme.secondaryTeal
                      : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.secondaryTeal
                        : (isDark
                            ? AppTheme.darkMutedText
                            : AppTheme.border),
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 16,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
