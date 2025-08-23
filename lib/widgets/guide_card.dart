import 'package:flutter/material.dart';
import '../models/guide.dart';

class GuideCard extends StatelessWidget {
  final Guide guide;
  final VoidCallback onTap;
  final VoidCallback onSaveToggle;

  const GuideCard({
    super.key,
    required this.guide,
    required this.onTap,
    required this.onSaveToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(guide.title),
        subtitle: Text('${guide.difficulty} • tap to read'),
        trailing: IconButton(
          icon: Icon(guide.saved ? Icons.star : Icons.star_border),
          onPressed: onSaveToggle,
        ),
        onTap: onTap,
      ),
    );
  }
}