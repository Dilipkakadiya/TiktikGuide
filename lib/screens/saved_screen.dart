import 'package:flutter/material.dart';
import 'package:tiktok_guide_app/models/guide.dart';
import 'package:tiktok_guide_app/screens/guide_detail_screen.dart';
import 'package:tiktok_guide_app/services/dummy_repository.dart';
import 'package:tiktok_guide_app/widgets/guide_card.dart';

class SavedScreen extends StatefulWidget {
  final DummyRepository repository;
  const SavedScreen({super.key, required this.repository});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) {
    final List<Guide> saved = widget.repository.getSaved();

    if (saved.isEmpty) {
      return const Center(child: Text('No saved guides yet.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: saved.length,
      itemBuilder: (context, i) {
        final g = saved[i];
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
    );
  }
}