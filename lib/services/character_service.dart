import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/character_page.dart';

class CharacterService {
  CharacterService({http.Client? client}) : _client = client ?? http.Client();

  static const _baseUrl = 'https://rickandmortyapi.com/api';
  final http.Client _client;

  Future<CharacterPage> fetchCharacters({
    int page = 1,
    String name = '',
  }) async {
    final uri = Uri.parse('$_baseUrl/character').replace(
      queryParameters: {
        'page': '$page',
        if (name.trim().isNotEmpty) 'name': name.trim(),
      },
    );

    final response = await _client
        .get(uri)
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 404) {
      return CharacterPage(
        characters: const [],
        currentPage: page,
      );
    }

    if (response.statusCode != 200) {
      throw CharacterServiceException(
        'Não foi possível carregar os personagens '
        '(HTTP ${response.statusCode}).',
      );
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const CharacterServiceException(
        'A resposta da API veio em um formato inesperado.',
      );
    }

    return CharacterPage.fromJson(decoded, currentPage: page);
  }

  void dispose() {
    _client.close();
  }
}

class CharacterServiceException implements Exception {
  const CharacterServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}
