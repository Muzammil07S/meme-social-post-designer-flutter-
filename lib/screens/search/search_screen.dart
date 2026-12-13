import 'package:flutter/material.dart';
import '../../models/design.dart';
import '../../routes/app_routes.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const List<Design> _allTemplates = [
    Design(id: 1, title: 'Trending Meme', text: 'When code compiles on first try'),
    Design(id: 2, title: 'Tree House Joke', text: 'Living up in the trees'),
    Design(id: 3, title: 'Street Art Banner', text: 'Urban creativity and design'),
    Design(id: 4, title: 'Birthday Post', text: 'Happy Birthday to my best friend!'),
    Design(id: 5, title: 'Classic Meme', text: 'One does not simply write bug-free code'),
    Design(id: 6, title: 'Motivational Quote', text: 'Keep going, you are doing great!'),
    Design(id: 7, title: 'Retro Sale Banner', text: '50% OFF Super Weekend Sale!'),
    Design(id: 8, title: 'Treasure Hunt Meme', text: 'Found the missing semicolon!'),
  ];

  String _query = '';

  @override
  Widget build(BuildContext context) {
    final cleanQuery = _query.trim().toLowerCase();
    final results = _allTemplates.where((d) {
      if (cleanQuery.isEmpty) return true;
      return d.title.toLowerCase().contains(cleanQuery) ||
          d.text.toLowerCase().contains(cleanQuery);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Marketplace')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              autofocus: true,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => setState(() => _query = ''),
                      )
                    : null,
                border: const OutlineInputBorder(),
                hintText: 'Search templates (e.g. tre, meme, quote)',
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.search_off, size: 64, color: Colors.grey),
                        const SizedBox(height: 12),
                        Text(
                          'No templates found for "$_query"',
                          style: const TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, i) {
                      final item = results[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        child: ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.image),
                          ),
                          title: Text(
                            item.title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(item.text),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.editor,
                            arguments: {
                              'name': item.title,
                              'color': Colors.deepPurple,
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
