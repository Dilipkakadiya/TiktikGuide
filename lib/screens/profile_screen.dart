import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 40)),
        const SizedBox(height: 12),
        const Center(child: Text('Guest User', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
        const SizedBox(height: 24),
        SwitchListTile(
          value: Theme.of(context).brightness == Brightness.dark,
          onChanged: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Dark mode: implement via theme provider in production.')),
            );
          },
          title: const Text('Dark Mode (placeholder)'),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.notifications_outlined),
          title: const Text('Notification Settings'),
          subtitle: const Text('Configure push notifications (placeholder).'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.help_outline),
          title: const Text('Contact & Feedback'),
          onTap: () {},
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.info_outline),
          title: Text('About'),
          subtitle: Text('TikTok Guide App – Flutter Starter v1.0'),
        ),
      ],
    );
  }
}