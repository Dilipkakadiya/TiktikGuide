import '../models/guide.dart';
import '../models/category.dart';

class DummyRepository {
  final List<Category> _categories = [
    Category(id: 'c1', name: 'Beginner Basics', emoji: '🎬'),
    Category(id: 'c2', name: 'Content Creation', emoji: '✨'),
    Category(id: 'c3', name: 'Growth & Engagement', emoji: '📈'),
    Category(id: 'c4', name: 'Monetization', emoji: '💰'),
  ];

  final List<Guide> _guides = [
    Guide(
      id: 'g1',
      title: 'Set up your TikTok profile',
      categoryId: 'c1',
      difficulty: 'Beginner',
      steps: [
        'Download TikTok and sign up.',
        'Choose a clear username & profile photo.',
        'Write a concise bio with keywords.',
        'Enable Pro/Business account to access analytics.'
      ],
      videoUrl: 'https://www.tiktok.com/',
    ),
    Guide(
      id: 'g2',
      title: 'Shoot your first video',
      categoryId: 'c1',
      difficulty: 'Beginner',
      steps: [
        'Pick a trending sound.',
        'Use natural light or a ring light.',
        'Keep clips short and snappy (1–5s).',
        'Add text overlays & captions.',
      ],
    ),
    Guide(
      id: 'g3',
      title: 'Hashtag strategy that works',
      categoryId: 'c3',
      difficulty: 'Advanced',
      steps: [
        'Mix 1–2 niche + 1–2 broad hashtags.',
        'Avoid banned/spammy tags.',
        'Iterate by reading analytics weekly.'
      ],
    ),
    Guide(
      id: 'g4',
      title: 'Monetize with brand deals',
      categoryId: 'c4',
      difficulty: 'Advanced',
      steps: [
        'Create a media kit (followers, views).',
        'Pitch to brands via email/DM.',
        'Offer packages (story + post + link).',
      ],
    ),
    Guide(
      id: 'g5',
      title: 'Editing like a pro',
      categoryId: 'c2',
      difficulty: 'Beginner',
      steps: [
        'Plan a hook in the first 2 seconds.',
        'Cut dead space; keep pace fast.',
        'Use captions for silent viewing.',
      ],
      videoUrl: 'https://www.youtube.com/watch?v=dQw4w9WgXcQ',
    ),
  ];

  List<Category> getCategories() => List.unmodifiable(_categories);

  List<Guide> getGuides({String? query, String? categoryId, String? difficulty}) {
    return _guides.where((g) {
      final matchesQuery = query == null || query.isEmpty
          ? true
          : g.title.toLowerCase().contains(query.toLowerCase());
      final matchesCategory = categoryId == null ? true : g.categoryId == categoryId;
      final matchesDiff = difficulty == null ? true : g.difficulty == difficulty;
      return matchesQuery && matchesCategory && matchesDiff;
    }).toList(growable: false);
  }

  void toggleSave(String guideId) {
    final idx = _guides.indexWhere((g) => g.id == guideId);
    if (idx != -1) {
      _guides[idx].saved = !_guides[idx].saved;
    }
  }

  List<Guide> getSaved() => _guides.where((g) => g.saved).toList(growable: false);

  Guide? getById(String id) {
    return _guides.firstWhere((g) => g.id == id, orElse: () => null as Guide);
  }
}