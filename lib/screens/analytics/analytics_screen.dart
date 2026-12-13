import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/design_provider.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final designProvider = context.watch<DesignProvider>();
    final memeCount = designProvider.totalMemesCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics & Insights'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Performance Overview',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStatCard(
                  title: 'Total Memes',
                  value: '$memeCount',
                  icon: Icons.image,
                  color: Colors.deepPurple,
                ),
                _buildStatCard(
                  title: 'Total Shares',
                  value: '128',
                  icon: Icons.share,
                  color: Colors.blue,
                ),
                _buildStatCard(
                  title: 'Total Likes',
                  value: '350',
                  icon: Icons.favorite,
                  color: Colors.red,
                ),
                _buildStatCard(
                  title: 'Drafts Saved',
                  value: '8',
                  icon: Icons.drafts,
                  color: Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Popular Categories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.trending_up, color: Colors.green),
                      title: Text('Classic Memes'),
                      trailing: Text('45%'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.format_quote, color: Colors.indigo),
                      title: Text('Motivational Quotes'),
                      trailing: Text('30%'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.celebration, color: Colors.pink),
                      title: Text('Birthday Posts'),
                      trailing: Text('25%'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
