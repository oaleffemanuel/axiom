import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/session_screen.dart';
import 'screens/timeline_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/create_project_screen.dart';
import 'services/data_store.dart';
import 'services/inactivity_notifier.dart';
import 'services/language_provider.dart';
import 'services/theme_provider.dart';
import 'services/tutorial_provider.dart';
import 'theme/axiom_theme.dart';
import 'widgets/glass_nav_bar.dart';
import 'widgets/tutorial_overlay.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Future.wait([
    DataStore().init(),
    ThemeProvider().init(),
    LanguageProvider().init(),
    TutorialProvider().init(),
  ]);

  runApp(const AxiomApp());
}

class AxiomApp extends StatelessWidget {
  const AxiomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([ThemeProvider(), LanguageProvider()]),
      builder: (context, _) {
        final themeMode = ThemeProvider().mode;

        final isDark = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system &&
                WidgetsBinding
                        .instance.platformDispatcher.platformBrightness ==
                    Brightness.dark);

        SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
              isDark ? Brightness.light : Brightness.dark,
          systemNavigationBarColor: Colors.transparent,
        ));

        return MaterialApp(
          title: 'Axiom',
          debugShowCheckedModeBanner: false,
          theme: AxiomTheme.lightTheme,
          darkTheme: AxiomTheme.darkTheme,
          themeMode: themeMode,
          home: const AppShell(),
        );
      },
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with WidgetsBindingObserver {
  int _currentIndex = 0;
  int _homeRefreshKey = 0;
  bool _showTutorial = false;
  bool _inactivityShown = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Show tutorial on first launch, or inactivity alert if applicable.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (TutorialProvider().shouldShowTutorial) {
        setState(() => _showTutorial = true);
      } else if (TutorialProvider().shouldShowInactivityAlert &&
          !_inactivityShown) {
        _showInactivityDialog();
      }
    });

    TutorialProvider().addListener(_onTutorialChanged);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    TutorialProvider().removeListener(_onTutorialChanged);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      TutorialProvider().recordAppOpened();
    }
  }

  void _onTutorialChanged() {
    if (TutorialProvider().shouldShowTutorial && !_showTutorial) {
      setState(() => _showTutorial = true);
    }
  }

  void _showInactivityDialog() {
    _inactivityShown = true;
    final t = LanguageProvider().s;
    final lang = LanguageProvider().language;
    final message = InactivityNotifier.randomMessage(lang);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        final ax = Theme.of(ctx).extension<AxiomColors>()!;
        return AlertDialog(
          backgroundColor: ax.surface,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              Icon(Icons.nights_stay_outlined,
                  size: 36, color: AxiomTheme.accent),
              const SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ax.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                t.getStarted,
                style: const TextStyle(
                  color: AxiomTheme.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([DataStore(), LanguageProvider()]),
      builder: (context, _) {
        return Scaffold(
          extendBody: true,
          body: Stack(
            children: [
              IndexedStack(
                index: _currentIndex,
                children: [
                  KeyedSubtree(
                    key: ValueKey('home_$_homeRefreshKey'),
                    child: HomeScreen(
                      onStartSession: () => setState(() => _currentIndex = 2),
                      onCreateProject: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const CreateProjectScreen()),
                        );
                      },
                      onViewAllProjects: () =>
                          setState(() => _currentIndex = 1),
                    ),
                  ),
                  const ProjectsScreen(),
                  const SessionScreen(),
                  const TimelineScreen(),
                  const SettingsScreen(),
                ],
              ),
              if (_showTutorial)
                TutorialOverlay(
                  onComplete: () => setState(() => _showTutorial = false),
                ),
            ],
          ),
          bottomNavigationBar: _showTutorial
              ? null
              : GlassNavBar(
                  currentIndex: _currentIndex,
                  onTap: (i) => setState(() {
                    if (i == 0) _homeRefreshKey++;
                    _currentIndex = i;
                  }),
                ),
        );
      },
    );
  }
}
