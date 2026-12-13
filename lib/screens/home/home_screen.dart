import 'package:flutter/material.dart';
import '../../routes/app_routes.dart';
import '../gallery/gallery_screen.dart';
import '../designs/my_designs_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  final _pages = const [GalleryScreen(), MyDesignsScreen(), SettingsScreen()];
  final _titles = const ['Template Marketplace', 'My Designs', 'Settings'];

  void _navigateToRoute(String route) {
    Navigator.pop(context); // Close drawer first smoothly
    Future.microtask(() {
      if (mounted) {
        Navigator.pushNamed(context, route);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_index],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.search),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Colors.deepPurple,
              ),
              accountName: Text(
                'Meme & Social Post Designer',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              accountEmail: Text('user@memeapp.com'),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.palette, size: 36, color: Colors.deepPurple),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.add_circle, color: Colors.deepPurple),
              title: const Text('New Meme Design'),
              onTap: () => _navigateToRoute(AppRoutes.editor),
            ),
            ListTile(
              leading: const Icon(Icons.login, color: Colors.deepPurple),
              title: const Text('Login & Sign Up'),
              onTap: () => _navigateToRoute(AppRoutes.login),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.storefront),
              title: const Text('Template Marketplace'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _index = 0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text('Categories'),
              onTap: () => _navigateToRoute(AppRoutes.categories),
            ),
            ListTile(
              leading: const Icon(Icons.text_fields),
              title: const Text('Text Styles & Fonts'),
              onTap: () => _navigateToRoute(AppRoutes.editor),
            ),
            ListTile(
              leading: const Icon(Icons.insights),
              title: const Text('Analytics & Insights'),
              onTap: () => _navigateToRoute(AppRoutes.analytics),
            ),
            ListTile(
              leading: const Icon(Icons.emoji_emotions),
              title: const Text('Stickers & Icons'),
              onTap: () => _navigateToRoute(AppRoutes.stickers),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Favorites'),
              onTap: () => _navigateToRoute(AppRoutes.favorites),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () => _navigateToRoute(AppRoutes.profile),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('About App'),
              onTap: () => _navigateToRoute(AppRoutes.about),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _index = 2);
              },
            ),
          ],
        ),
      ),
      body: IndexedStack(index: _index, children: _pages),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.editor),
        icon: const Icon(Icons.add),
        label: const Text('Create Meme'),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Templates',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: 'My Designs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
