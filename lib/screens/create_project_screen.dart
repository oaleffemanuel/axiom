import 'package:flutter/material.dart';
import '../models/project.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';

class CreateProjectScreen extends StatefulWidget {
  const CreateProjectScreen({super.key});

  @override
  State<CreateProjectScreen> createState() => _CreateProjectScreenState();
}

class _CreateProjectScreenState extends State<CreateProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _goalController = TextEditingController();
  String _category = projectCategories.first;
  Difficulty _difficulty = Difficulty.medium;

  @override
  void dispose() {
    _nameController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final t = LanguageProvider().s;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.newProject),
        leading: IconButton(
          icon: const Icon(Icons.close, size: 22),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: t.projectName),
                  style: TextStyle(color: ax.textPrimary),
                  textCapitalization: TextCapitalization.sentences,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? t.required_ : null,
                ),
                const SizedBox(height: 20),

                DropdownButtonFormField<String>(
                  initialValue: _category,
                  decoration: InputDecoration(labelText: t.category),
                  dropdownColor: ax.surfaceLight,
                  style: TextStyle(color: ax.textPrimary),
                  items: projectCategories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _category = v!),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _goalController,
                  decoration: InputDecoration(
                    labelText: t.goalOutput,
                    hintText: t.goalHint,
                  ),
                  style: TextStyle(color: ax.textPrimary),
                  textCapitalization: TextCapitalization.sentences,
                  maxLines: 2,
                ),
                const SizedBox(height: 24),

                Text(
                  t.difficulty,
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: Difficulty.values.map((d) {
                    final selected = d == _difficulty;
                    final label = switch (d) {
                      Difficulty.easy => t.easy,
                      Difficulty.medium => t.medium,
                      Difficulty.hard => t.hard,
                    };
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: d != Difficulty.hard ? 10 : 0,
                        ),
                        child: GestureDetector(
                          onTap: () => setState(() => _difficulty = d),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: selected
                                  ? AxiomTheme.accent.withValues(alpha: 0.15)
                                  : ax.surfaceLight,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: selected
                                    ? AxiomTheme.accent
                                    : ax.border,
                                width: selected ? 1 : 0.5,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                label,
                                style: TextStyle(
                                  color: selected
                                      ? AxiomTheme.accent
                                      : ax.textSecondary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 44),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _save,
                    child: Text(t.saveProject),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final project = Project(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      category: _category,
      goal: _goalController.text.trim(),
      difficulty: _difficulty,
      createdAt: DateTime.now(),
    );

    DataStore().addProject(project);
    Navigator.pop(context);
  }
}
