import 'package:flutter/material.dart';
import 'package:tiktok_guide_app/screens/home_screen.dart';
import 'package:tiktok_guide_app/screens/categories_screen.dart';
import 'package:tiktok_guide_app/screens/saved_screen.dart';
import 'package:tiktok_guide_app/screens/profile_screen.dart';
import 'package:tiktok_guide_app/services/dummy_repository.dart';
import 'package:tiktok_guide_app/screens/ai_assistant_screen.dart';

void main() {
  runApp(const TikTokGuideApp());
}

class TikTokGuideApp extends StatefulWidget {
  const TikTokGuideApp({super.key});

  @override
  State<TikTokGuideApp> createState() => _TikTokGuideAppState();
}

class _TikTokGuideAppState extends State<TikTokGuideApp> {
  int _currentIndex = 0;
  final repo = DummyRepository();

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(repository: repo),
      CategoriesScreen(repository: repo),
      SavedScreen(repository: repo),
      ProfileScreen(repository: repo),
    ];

    return MaterialApp(
      title: 'TikTok Guide',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('TikTok Guide'),
          centerTitle: true,
        ),
        body: pages[_currentIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.category_outlined), selectedIcon: Icon(Icons.category), label: 'Categories'),
            NavigationDestination(icon: Icon(Icons.star_border), selectedIcon: Icon(Icons.star), label: 'Saved'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
          ],
          onDestinationSelected: (i) => setState(() => _currentIndex = i),
        ),
        floatingActionButton: _currentIndex == 0
            ? FloatingActionButton.extended(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => AIAssistantScreen()));
                },
                label: const Text('AI Assistant'),
                icon: const Icon(Icons.smart_toy_outlined),
              )
            : null,
      ),
    );
  }
}