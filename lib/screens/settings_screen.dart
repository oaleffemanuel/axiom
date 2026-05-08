import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../services/tutorial_provider.dart';
import '../services/theme_provider.dart';
import '../theme/axiom_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;

    return ListenableBuilder(
      listenable:
          Listenable.merge([LanguageProvider(), TutorialProvider(), DataStore()]),
      builder: (context, _) {
        final t = LanguageProvider().s;

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  t.settings,
                  style: TextStyle(
                    color: ax.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w300,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 32),

                // Theme section
                Text(
                  t.appearance,
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                _ThemeSelector(ax: ax, t: t),

                const SizedBox(height: 32),

                // Language section
                Text(
                  t.language,
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                _LanguageSelector(ax: ax),

                const SizedBox(height: 32),

                // Focus section
                Text(
                  t.focusSettings,
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                _FocusSettingsCard(ax: ax, t: t),

                const SizedBox(height: 32),

                // Data section
                Text(
                  t.dataSettings,
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                _ResetConstructionCard(ax: ax, t: t),

                const SizedBox(height: 32),

                // Contact section
                Text(
                  t.contactSection,
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                _ContactCreatorCard(ax: ax, t: t),

                const SizedBox(height: 32),

                // About section
                Text(
                  t.about,
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ax.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: ax.border, width: 0.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.appName,
                        style: TextStyle(
                          color: ax.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        t.intellectualGrowthTracker,
                        style: TextStyle(
                          color: ax.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${t.version} 1.0.0',
                        style: TextStyle(
                          color: ax.textSecondary,
                          fontSize: 12,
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

/// Segmented theme selector: Dark / Light / System.
class _ThemeSelector extends StatelessWidget {
  final AxiomColors ax;
  final S t;

  const _ThemeSelector({required this.ax, required this.t});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ThemeProvider(),
      builder: (context, _) {
        final current = ThemeProvider().mode;

        return Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: ax.surfaceLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ax.border, width: 0.5),
          ),
          child: Row(
            children: [
              _option(t.dark, Icons.dark_mode_outlined, ThemeMode.dark,
                  current),
              _option(t.light, Icons.light_mode_outlined,
                  ThemeMode.light, current),
              _option(t.system, Icons.phone_android_outlined,
                  ThemeMode.system, current),
            ],
          ),
        );
      },
    );
  }

  Widget _option(
      String label, IconData icon, ThemeMode mode, ThemeMode current) {
    final isActive = mode == current;

    return Expanded(
      child: GestureDetector(
        onTap: () => ThemeProvider().setMode(mode),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? ax.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: isActive ? ax.border : Colors.transparent,
              width: 0.5,
            ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 18,
                color: isActive ? AxiomTheme.accent : ax.textSecondary,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: isActive ? ax.textPrimary : ax.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Language selector with 4 options in a grid.
class _LanguageSelector extends StatelessWidget {
  final AxiomColors ax;

  const _LanguageSelector({required this.ax});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: LanguageProvider(),
      builder: (context, _) {
        final current = LanguageProvider().language;

        return Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: ax.surfaceLight,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ax.border, width: 0.5),
          ),
          child: Row(
            children: AppLanguage.values.map((lang) {
              final isActive = lang == current;

              return Expanded(
                child: GestureDetector(
                  onTap: () => LanguageProvider().setLanguage(lang),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isActive ? ax.surface : Colors.transparent,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(
                        color: isActive ? ax.border : Colors.transparent,
                        width: 0.5,
                      ),
                      boxShadow: isActive
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      children: [
                        Text(
                          lang.code,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight:
                                isActive ? FontWeight.w700 : FontWeight.w500,
                            color: isActive
                                ? AxiomTheme.accent
                                : ax.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          lang.label,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w400,
                            color: isActive
                                ? ax.textPrimary
                                : ax.textSecondary,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

/// Focus alert toggle + inactivity alert toggle.
class _FocusSettingsCard extends StatelessWidget {
  final AxiomColors ax;
  final S t;

  const _FocusSettingsCard({required this.ax, required this.t});

  @override
  Widget build(BuildContext context) {
    final tutorial = TutorialProvider();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ax.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ax.border, width: 0.5),
      ),
      child: Column(
        children: [
          // Focus exit alert toggle
          Row(
            children: [
              Icon(Icons.shield_outlined, size: 18, color: ax.textSecondary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.focusExitAlert,
                      style: TextStyle(
                        color: ax.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      t.focusExitAlertDesc,
                      style: TextStyle(
                        color: ax.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Switch.adaptive(
                value: tutorial.focusAlertEnabled,
                onChanged: (v) => tutorial.setFocusAlert(v),
                activeTrackColor: AxiomTheme.accent,
              ),
            ],
          ),
          const Divider(height: 24),
          // Inactivity alert toggle
          Row(
            children: [
              Icon(Icons.notifications_outlined,
                  size: 18, color: ax.textSecondary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.inactivityAlert,
                      style: TextStyle(
                        color: ax.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      t.inactivityAlertDesc,
                      style: TextStyle(
                        color: ax.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Switch.adaptive(
                value: tutorial.inactivityAlertEnabled,
                onChanged: (v) => tutorial.setInactivityAlert(v),
                activeTrackColor: AxiomTheme.accent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Reset construction days card.
class _ResetConstructionCard extends StatelessWidget {
  final AxiomColors ax;
  final S t;

  const _ResetConstructionCard({required this.ax, required this.t});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showResetDialog(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ax.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: ax.border, width: 0.5),
        ),
        child: Row(
          children: [
            Icon(Icons.restart_alt_outlined, size: 18, color: ax.textSecondary),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.resetConstruction,
                    style: TextStyle(
                      color: ax.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    t.resetConstructionDesc,
                    style: TextStyle(
                      color: ax.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 18, color: ax.textSecondary),
          ],
        ),
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: ax.surface,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            t.resetConstructionTitle,
            style: TextStyle(
              color: ax.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          content: Text(
            t.resetConstructionConfirm,
            style: TextStyle(
              color: ax.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                t.cancel,
                style: TextStyle(color: ax.textSecondary),
              ),
            ),
            TextButton(
              onPressed: () {
                DataStore().resetConstruction();
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(t.resetConstructionDone)),
                );
              },
              child: Text(
                t.resetConstruction,
                style: const TextStyle(
                  color: AxiomTheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Contact the creator card.
class _ContactCreatorCard extends StatelessWidget {
  final AxiomColors ax;
  final S t;

  const _ContactCreatorCard({required this.ax, required this.t});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _launchEmail(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ax.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: ax.border, width: 0.5),
        ),
        child: Row(
          children: [
            Icon(Icons.mail_outline_rounded, size: 18, color: ax.textSecondary),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.contactCreator,
                    style: TextStyle(
                      color: ax.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    t.contactCreatorDesc,
                    style: TextStyle(
                      color: ax.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 18, color: ax.textSecondary),
          ],
        ),
      ),
    );
  }

  void _launchEmail(BuildContext context) {
    // Use MethodChannel or url_launcher equivalent.
    // For now, copy email to clipboard and show snackbar.
    // TODO: Add url_launcher dependency for proper mailto: intent.
    final t = LanguageProvider().s;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('ealeff586@gmail.com — ${t.contactCreatorCopied}')),
    );
  }
}
