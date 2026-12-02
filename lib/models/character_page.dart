import 'character.dart';

class CharacterPage {
  const CharacterPage({
    required this.characters,
    required this.currentPage,
    this.nextPage,
    this.previousPage,
  });

  final List<Character> characters;
  final int currentPage;
  final int? nextPage;
  final int? previousPage;

  factory CharacterPage.fromJson(
    Map<String, dynamic> json, {
    required int currentPage,
  }) {
    final info = json['info'] as Map<String, dynamic>? ?? {};
    final results = json['results'] as List<dynamic>? ?? [];

    int? pageFromUrl(String? url) {
      if (url == null || url.isEmpty) return null;
      return int.tryParse(Uri.parse(url).queryParameters['page'] ?? '');
    }

    return CharacterPage(
      characters: results
          .whereType<Map<String, dynamic>>()
          .map(Character.fromJson)
          .toList(),
      currentPage: currentPage,
      nextPage: pageFromUrl(info['next'] as String?),
      previousPage: pageFromUrl(info['prev'] as String?),
    );
  }
}
