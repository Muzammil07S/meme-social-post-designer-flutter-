import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/design_provider.dart';
import '../../routes/app_routes.dart';

class MyDesignsScreen extends StatelessWidget {
  const MyDesignsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final designProvider = context.watch<DesignProvider>();
    final designs = designProvider.designs;

    return Scaffold(
      body: designs.isEmpty
          ? const Center(
              child: Text(
                'No saved designs yet',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: designs.length,
              itemBuilder: (context, i) {
                final d = designs[i];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.image),
                    ),
                    title: Text(
                      d.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(d.text),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        context.read<DesignProvider>().removeDesign(d.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Removed "${d.title}"')),
                        );
                      },
                    ),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.designDetail,
                      arguments: d,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
