import 'package:flutter/material.dart';
import 'package:tiktok_guide_app/models/category.dart';
import 'package:tiktok_guide_app/models/guide.dart';
import 'package:tiktok_guide_app/screens/guide_detail_screen.dart';
import 'package:tiktok_guide_app/services/dummy_repository.dart';
import 'package:tiktok_guide_app/widgets/guide_card.dart';

class CategoriesScreen extends StatefulWidget {
  final DummyRepository repository;
  const CategoriesScreen({super.key, required this.repository});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String? _selectedCategoryId;
  String? _difficulty;

  @override
  Widget build(BuildContext context) {
    final List<Category> cats = widget.repository.getCategories();
    final List<Guide> guides = widget.repository.getGuides(
      categoryId: _selectedCategoryId,
      difficulty: _difficulty,
    );

    return Row(
      children: [
        // Left panel: categories
        Expanded(
          flex: 1,
          child: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final c in cats)
                    ChoiceChip(
                      label: Text('${c.emoji} ${c.name}'),
                      selected: _selectedCategoryId == c.id,
                      onSelected: (sel) => setState(() => _selectedCategoryId = sel ? c.id : null),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Difficulty', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('Beginner'),
                    selected: _difficulty == 'Beginner',
                    onSelected: (sel) => setState(() => _difficulty = sel ? 'Beginner' : null),
                  ),
                  ChoiceChip(
                    label: const Text('Advanced'),
                    selected: _difficulty == 'Advanced',
                    onSelected: (sel) => setState(() => _difficulty = sel ? 'Advanced' : null),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => setState(() {
                  _selectedCategoryId = null;
                  _difficulty = null;
                }),
                child: const Text('Clear filters'),
              )
            ],
          ),
        ),

        // Right panel: results
        Expanded(
          flex: 2,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: guides.length,
            itemBuilder: (context, i) {
              final g = guides[i];
              return GuideCard(
                guide: g,
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => GuideDetailScreen(guide: g, repository: widget.repository),
                  )).then((_) => setState(() {}));
                },
                onSaveToggle: () {
                  setState(() => widget.repository.toggleSave(g.id));
                },
              );
            },
          ),
        ),
      ],
    );
  }
}