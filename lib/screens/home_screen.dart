import 'package:flutter/material.dart';
import 'package:tiktok_guide_app/models/guide.dart';
import 'package:tiktok_guide_app/screens/guide_detail_screen.dart';
import 'package:tiktok_guide_app/services/dummy_repository.dart';
import 'package:tiktok_guide_app/widgets/guide_card.dart';

class HomeScreen extends StatefulWidget {
  final DummyRepository repository;
  const HomeScreen({super.key, required this.repository});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final List<Guide> guides = widget.repository.getGuides(query: _query);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search guides...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Featured Guides', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () {},
                child: const Text('See all'),
              )
            ],
          ),
          Expanded(
            child: ListView.builder(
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
      ),
    );
  }
}