import 'package:flutter/material.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';
import '../widgets/project_card.dart';
import 'create_project_screen.dart';
import 'project_detail_screen.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final t = LanguageProvider().s;
    final projects = DataStore().projects;

    return SafeArea(
      child: projects.isEmpty
          ? _emptyState(context, ax, t)
          : _projectList(context, ax, t, projects),
    );
  }

  Widget _emptyState(BuildContext context, AxiomColors ax, dynamic t) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.folder_open_outlined, size: 48, color: ax.textSecondary),
            const SizedBox(height: 20),
            Text(
              t.noProjectsYet,
              style: TextStyle(
                color: ax.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.noProjectsDesc,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ax.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: () => _navigateToCreate(context),
              child: Text(t.createProject),
            ),
          ],
        ),
      ),
    );
  }

  Widget _projectList(
      BuildContext context, AxiomColors ax, dynamic t, List projects) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 16, 4),
          child: Row(
            children: [
              Text(
                '${projects.length} ${t.projects.toLowerCase()}',
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 13,
                  letterSpacing: 0.5,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.add, size: 20),
                color: AxiomTheme.accent,
                onPressed: () => _navigateToCreate(context),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
            itemCount: projects.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              return ProjectCard(
                project: projects[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProjectDetailScreen(project: projects[index]),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _navigateToCreate(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateProjectScreen()),
    );
  }
}
