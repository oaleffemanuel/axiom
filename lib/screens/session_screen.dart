import 'dart:async';
import 'package:flutter/material.dart';
import '../models/distraction_guard.dart';
import '../models/project.dart';
import '../models/session.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../services/tutorial_provider.dart';
import '../theme/axiom_theme.dart';

class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key});

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen>
    with WidgetsBindingObserver {
  String? _selectedProjectId;
  Timer? _timer;
  int _elapsedSeconds = 0;
  bool _isRunning = false;
  bool _isFinished = false;
  DateTime? _sessionStartTime;
  GuardStatus _guardStatus = GuardStatus.off;

  final _workedOnController = TextEditingController();
  final _understoodController = TextEditingController();
  final _outputController = TextEditingController();

  Project? get _selectedProject {
    if (_selectedProjectId == null) return null;
    return DataStore().getProject(_selectedProjectId!);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _workedOnController.dispose();
    _understoodController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_isRunning) {
      if (state == AppLifecycleState.paused ||
          state == AppLifecycleState.inactive) {
        setState(() => _guardStatus = GuardStatus.warning);
      } else if (state == AppLifecycleState.resumed) {
        setState(() => _guardStatus = GuardStatus.active);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final t = LanguageProvider().s;
    final store = DataStore();
    final projects = store.projects;

    if (_selectedProjectId != null &&
        store.getProject(_selectedProjectId!) == null) {
      _selectedProjectId = null;
      if (_isRunning || _elapsedSeconds > 0) {
        _timer?.cancel();
        _elapsedSeconds = 0;
        _isRunning = false;
        _isFinished = false;
        _sessionStartTime = null;
        _guardStatus = GuardStatus.off;
      }
    }

    if (_isFinished) return _reflectionView(ax, t);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 120),
        child: Column(
          children: [
            const SizedBox(height: 48),

            if (projects.isEmpty) ...[
              const SizedBox(height: 80),
              Icon(Icons.folder_open_outlined, size: 40, color: ax.textSecondary),
              const SizedBox(height: 16),
              Text(
                t.createProjectFirst,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
            ] else ...[
              Text(
                t.project,
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: ax.surfaceLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: ax.border, width: 0.5),
                ),
                child: DropdownButton<String>(
                  value: _selectedProjectId,
                  hint: Text(t.selectProject,
                      style: TextStyle(color: ax.textSecondary)),
                  isExpanded: true,
                  underline: const SizedBox(),
                  dropdownColor: ax.surfaceLight,
                  style: TextStyle(color: ax.textPrimary, fontSize: 15),
                  items: projects
                      .map((p) =>
                          DropdownMenuItem(value: p.id, child: Text(p.name)))
                      .toList(),
                  onChanged: _isRunning
                      ? null
                      : (v) => setState(() => _selectedProjectId = v),
                ),
              ),

              const SizedBox(height: 48),

              Text(
                _formatTime(_elapsedSeconds),
                style: TextStyle(
                  color: ax.textPrimary,
                  fontSize: 72,
                  fontWeight: FontWeight.w100,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  letterSpacing: 4,
                  height: 1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _isRunning
                    ? t.deepWorkInProgress
                    : _elapsedSeconds > 0
                        ? t.paused
                        : t.readyWhenYouAre,
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 13,
                  letterSpacing: 0.5,
                ),
              ),

              if (_isRunning || _elapsedSeconds > 0) ...[
                const SizedBox(height: 28),
                _distractionGuardCard(ax, t),
              ],

              const SizedBox(height: 48),

              if (!_isRunning && _elapsedSeconds == 0)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed:
                        _selectedProjectId != null ? _startSession : null,
                    child: Text(t.start),
                  ),
                )
              else if (_isRunning)
                Row(
                  children: [
                    Expanded(
                        child: OutlinedButton(
                            onPressed: _pauseSession,
                            child: Text(t.pause))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _finishSession,
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AxiomTheme.success),
                        child: Text(t.finish),
                      ),
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: OutlinedButton(
                                onPressed: _resumeSession,
                                child: Text(t.resume))),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _finishSession,
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AxiomTheme.success),
                            child: Text(t.finish),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: _discardSession,
                      child: Text(t.discardSession,
                          style:
                              TextStyle(color: ax.textSecondary, fontSize: 13)),
                    ),
                  ],
                ),

              if (!_isRunning && _elapsedSeconds == 0) ...[
                const SizedBox(height: 32),
                _focusGuardInfoCard(ax, t),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _distractionGuardCard(AxiomColors ax, dynamic t) {
    final isWarning = _guardStatus == GuardStatus.warning;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ax.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isWarning
              ? AxiomTheme.error.withValues(alpha: 0.5)
              : ax.border,
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isWarning ? Icons.warning_amber_rounded : Icons.shield_outlined,
            size: 18,
            color: isWarning ? AxiomTheme.error : AxiomTheme.success,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isWarning ? t.focusInterrupted : t.distractionGuardActive,
                  style: TextStyle(
                    color: ax.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isWarning ? t.focusInterruptedDesc : t.stayFocused,
                  style: TextStyle(color: ax.textSecondary, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Simple info card explaining Focus Guard behavior (replaces old AllowedApps section).
  Widget _focusGuardInfoCard(AxiomColors ax, dynamic t) {
    final alertEnabled = TutorialProvider().focusAlertEnabled;

    return Container(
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
          Row(
            children: [
              Icon(Icons.shield_outlined, size: 16, color: ax.textSecondary),
              const SizedBox(width: 8),
              Text(
                t.distractionGuard,
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: alertEnabled
                      ? AxiomTheme.success.withValues(alpha: 0.1)
                      : ax.surfaceLight,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  alertEnabled ? 'ON' : 'OFF',
                  style: TextStyle(
                    color: alertEnabled ? AxiomTheme.success : ax.textSecondary,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            t.focusGuardExplanation,
            style: TextStyle(
              color: ax.textSecondary,
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _reflectionView(AxiomColors ax, dynamic t) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(t.reflect,
                style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5)),
            const SizedBox(height: 16),
            Text(_selectedProject?.name ?? '',
                style: TextStyle(
                    color: ax.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w300)),
            const SizedBox(height: 4),
            Text(_formatTime(_elapsedSeconds),
                style: const TextStyle(
                    color: AxiomTheme.accent,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1)),
            const SizedBox(height: 32),
            TextFormField(
              controller: _workedOnController,
              decoration: InputDecoration(labelText: t.whatWorkedOn),
              style: TextStyle(color: ax.textPrimary),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _understoodController,
              decoration: InputDecoration(labelText: t.whatUnderstood),
              style: TextStyle(color: ax.textPrimary),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _outputController,
              decoration: InputDecoration(labelText: t.whatOutput),
              style: TextStyle(color: ax.textPrimary),
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
            ),
            const SizedBox(height: 36),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: _saveSession, child: Text(t.saveSession)),
            ),
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: _discardSession,
                child: Text(t.discard,
                    style:
                        TextStyle(color: ax.textSecondary, fontSize: 13)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _startSession() {
    _sessionStartTime = DateTime.now();
    _isRunning = true;
    _guardStatus = GuardStatus.active;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _elapsedSeconds++);
    });
    setState(() {});
  }

  void _pauseSession() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _guardStatus = GuardStatus.off;
    });
  }

  void _resumeSession() {
    _isRunning = true;
    _guardStatus = GuardStatus.active;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _elapsedSeconds++);
    });
    setState(() {});
  }

  void _finishSession() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _isFinished = true;
      _guardStatus = GuardStatus.off;
    });
  }

  void _discardSession() {
    _timer?.cancel();
    setState(() {
      _elapsedSeconds = 0;
      _isRunning = false;
      _isFinished = false;
      _sessionStartTime = null;
      _selectedProjectId = null;
      _guardStatus = GuardStatus.off;
      _workedOnController.clear();
      _understoodController.clear();
      _outputController.clear();
    });
  }

  void _saveSession() {
    final project = _selectedProject;
    if (project == null) return;

    final session = DeepSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      projectId: project.id,
      projectName: project.name,
      startedAt: _sessionStartTime ?? DateTime.now(),
      durationSeconds: _elapsedSeconds,
      workedOn: _workedOnController.text.trim(),
      understood: _understoodController.text.trim(),
      output: _outputController.text.trim(),
    );

    DataStore().addSession(session);
    final messenger = ScaffoldMessenger.of(context);
    final t = LanguageProvider().s;

    setState(() {
      _elapsedSeconds = 0;
      _isFinished = false;
      _isRunning = false;
      _sessionStartTime = null;
      _selectedProjectId = null;
      _guardStatus = GuardStatus.off;
      _workedOnController.clear();
      _understoodController.clear();
      _outputController.clear();
    });

    messenger.showSnackBar(SnackBar(content: Text(t.sessionSaved)));
  }

  String _formatTime(int totalSeconds) {
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}
