import 'package:flutter/material.dart';

import '../models/character.dart';
import '../services/character_service.dart';
import '../widgets/character_card.dart';

class CharacterListPage extends StatefulWidget {
  const CharacterListPage({super.key});

  @override
  State<CharacterListPage> createState() => _CharacterListPageState();
}

class _CharacterListPageState extends State<CharacterListPage> {
  final CharacterService _service = CharacterService();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  List<Character> _characters = [];
  bool _isLoading = true;
  String? _error;
  String _search = '';
  int _page = 1;
  int? _nextPage;

  @override
  void initState() {
    super.initState();
    _loadCharacters();
  }

  Future<void> _loadCharacters({bool reset = true}) async {
    if (_isLoading && !reset) return;

    setState(() {
      _isLoading = true;
      _error = null;
      if (reset) {
        _page = 1;
        _characters = [];
      }
    });

    try {
      final result = await _service.fetchCharacters(
        page: _page,
        name: _search,
      );
      if (!mounted) return;
      setState(() {
        _characters = reset
            ? result.characters
            : [..._characters, ...result.characters];
        _nextPage = result.nextPage;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _isLoading = false;
      });
    }
  }

  void _searchCharacters(String value) {
    _search = value;
    _loadCharacters();
  }

  @override
  void dispose() {
    _service.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Multiverso Explorer',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: _searchCharacters,
              decoration: InputDecoration(
                hintText: 'Buscar personagem...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: 'Limpar busca',
                  onPressed: () {
                    _searchController.clear();
                    _searchCharacters('');
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
          ),
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading && _characters.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _characters.isEmpty) {
      return _MessageState(
        message: _error!,
        actionLabel: 'Tentar novamente',
        onAction: _loadCharacters,
      );
    }

    if (_characters.isEmpty) {
      return const _MessageState(message: 'Nenhum personagem encontrado.');
    }

    return RefreshIndicator(
      onRefresh: _loadCharacters,
      child: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _characters.length + 1,
        itemBuilder: (context, index) {
          if (index < _characters.length) {
            return CharacterCard(character: _characters[index]);
          }

          if (_isLoading) {
            return const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          if (_error != null) {
            return _MessageState(
              message: _error!,
              actionLabel: 'Tentar novamente',
              onAction: () => _loadCharacters(reset: false),
            );
          }

          if (_nextPage != null) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Center(
                child: OutlinedButton(
                  onPressed: () {
                    _page = _nextPage!;
                    _loadCharacters(reset: false);
                  },
                  child: const Text('Carregar mais'),
                ),
              ),
            );
          }

          return const SizedBox(height: 20);
        },
      ),
    );
  }
}

class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            if (onAction != null) ...[
              const SizedBox(height: 12),
              FilledButton(
                onPressed: onAction,
                child: Text(actionLabel ?? 'Tentar novamente'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
