import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:tiktok_guide_app/models/guide.dart';
import 'package:tiktok_guide_app/services/dummy_repository.dart';

class GuideDetailScreen extends StatefulWidget {
  final Guide guide;
  final DummyRepository repository;
  const GuideDetailScreen({super.key, required this.guide, required this.repository});

  @override
  State<GuideDetailScreen> createState() => _GuideDetailScreenState();
}

class _GuideDetailScreenState extends State<GuideDetailScreen> {
  Future<void> _openLink(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.guide;
    return Scaffold(
      appBar: AppBar(
        title: Text(g.title),
        actions: [
          IconButton(
            icon: Icon(g.saved ? Icons.star : Icons.star_border),
            onPressed: () {
              setState(() => widget.repository.toggleSave(g.id));
            },
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Chip(label: Text(g.difficulty)),
              const SizedBox(width: 8),
              Chip(label: Text('Category: ${g.categoryId.toUpperCase()}')),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Steps', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          for (int i = 0; i < g.steps.length; i++)
            ListTile(
              leading: CircleAvatar(child: Text('${i + 1}')),
              title: Text(g.steps[i]),
            ),
          const SizedBox(height: 16),
          if (g.videoUrl != null)
            FilledButton.icon(
              onPressed: () => _openLink(g.videoUrl!),
              icon: const Icon(Icons.play_circle_outline),
              label: const Text('Open example video'),
            ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 12),
          const Text('Monetization Placeholder', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            'TODO: Integrate AdMob banners/interstitials here. '
            'For now, this is a placeholder to mark ad spots.',
            style: TextStyle(color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}