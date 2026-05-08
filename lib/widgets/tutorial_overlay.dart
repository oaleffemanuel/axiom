import 'package:flutter/material.dart';
import '../services/language_provider.dart';
import '../services/tutorial_provider.dart';
import '../theme/axiom_theme.dart';

/// Full-screen tutorial overlay with 7 steps.
/// Displays a card-based walkthrough with navigation dots.
class TutorialOverlay extends StatefulWidget {
  final VoidCallback onComplete;

  const TutorialOverlay({super.key, required this.onComplete});

  @override
  State<TutorialOverlay> createState() => _TutorialOverlayState();
}

class _TutorialOverlayState extends State<TutorialOverlay>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;
  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;

  static const _stepIcons = [
    Icons.auto_awesome_outlined,
    Icons.folder_outlined,
    Icons.play_circle_outline,
    Icons.edit_note_outlined,
    Icons.shield_outlined,
    Icons.emoji_events_outlined,
    Icons.rocket_launch_outlined,
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentStep < 6) {
      setState(() => _currentStep++);
    } else {
      _finish();
    }
  }

  void _previous() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  void _skip() => _finish();

  void _finish() {
    TutorialProvider().markTutorialSeen();
    _fadeController.reverse().then((_) => widget.onComplete());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = LanguageProvider().s;

    final titles = [
      t.tutorialStep1Title,
      t.tutorialStep2Title,
      t.tutorialStep3Title,
      t.tutorialStep4Title,
      t.tutorialStep5Title,
      t.tutorialStep6Title,
      t.tutorialStep7Title,
    ];
    final bodies = [
      t.tutorialStep1Body,
      t.tutorialStep2Body,
      t.tutorialStep3Body,
      t.tutorialStep4Body,
      t.tutorialStep5Body,
      t.tutorialStep6Body,
      t.tutorialStep7Body,
    ];

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Material(
        color: Colors.black.withValues(alpha: isDark ? 0.85 : 0.75),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                // Skip button
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: GestureDetector(
                      onTap: _skip,
                      child: Text(
                        t.skip,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                // Icon
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Container(
                    key: ValueKey(_currentStep),
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AxiomTheme.accent.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Icon(
                        _stepIcons[_currentStep],
                        size: 32,
                        color: AxiomTheme.accentLight,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Step indicator
                Text(
                  '${_currentStep + 1}/7',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.35),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 16),

                // Title
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    titles[_currentStep],
                    key: ValueKey('title_$_currentStep'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w300,
                      letterSpacing: -0.3,
                      height: 1.3,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Body
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Padding(
                    key: ValueKey('body_$_currentStep'),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      bodies[_currentStep],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),

                const Spacer(flex: 2),

                // Dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(7, (i) {
                    final isActive = i == _currentStep;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 20 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AxiomTheme.accent
                            : Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 32),

                // Navigation buttons
                Row(
                  children: [
                    if (_currentStep > 0)
                      Expanded(
                        child: GestureDetector(
                          onTap: _previous,
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.12),
                                width: 0.5,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                t.previous,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.7),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (_currentStep > 0) const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: _next,
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: AxiomTheme.accent.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AxiomTheme.accent.withValues(alpha: 0.35),
                              width: 0.5,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              _currentStep < 6 ? t.next : t.getStarted,
                              style: const TextStyle(
                                color: AxiomTheme.accentLight,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
