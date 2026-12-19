import 'package:flutter/material.dart';

void main() {
  runApp(const CloudDriveApp());
}

class CloudDriveApp extends StatelessWidget {
  const CloudDriveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CloudDrive',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1769E0)),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;

  static const destinations = [
    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.folder_outlined), selectedIcon: Icon(Icons.folder), label: 'Files'),
    NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'Shared'),
    NavigationDestination(icon: Icon(Icons.star_outline), selectedIcon: Icon(Icons.star), label: 'Favorites'),
    NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final labels = ['Home', 'My Files', 'Shared', 'Favorites', 'Profile'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('CloudDrive', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search), tooltip: 'Search'),
          const Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(child: Icon(Icons.person_outline)),
          ),
        ],
      ),
      body: selectedIndex == 0
          ? const HomeContent()
          : Center(
              child: Text('${labels[selectedIndex]} — coming soon',
                  style: Theme.of(context).textTheme.titleLarge),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cloud uploads will be enabled after backend setup.')),
        ),
        icon: const Icon(Icons.cloud_upload_outlined),
        label: const Text('Upload'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        destinations: destinations,
        onDestinationSelected: (index) => setState(() => selectedIndex = index),
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Your files, everywhere.', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text('Welcome to your CloudDrive workspace.'),
        const SizedBox(height: 22),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [Icon(Icons.cloud_outlined, size: 30), SizedBox(width: 10), Text('Cloud storage', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
              const SizedBox(height: 18),
              const Text('0 GB used of 1 TB'),
              const SizedBox(height: 10),
              const LinearProgressIndicator(value: 0),
              const SizedBox(height: 8),
              Text('Demo quota display — server quota is not connected yet.', style: Theme.of(context).textTheme.bodySmall),
            ]),
          ),
        ),
        const SizedBox(height: 24),
        Text('Quick access', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        const Wrap(spacing: 10, runSpacing: 10, children: [
          QuickTile(icon: Icons.description_outlined, label: 'Documents'),
          QuickTile(icon: Icons.photo_outlined, label: 'Photos'),
          QuickTile(icon: Icons.video_library_outlined, label: 'Videos'),
          QuickTile(icon: Icons.folder_outlined, label: 'Folders'),
        ]),
        const SizedBox(height: 24),
        Text('Recent files', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        const Card(child: ListTile(leading: Icon(Icons.insert_drive_file_outlined), title: Text('No files yet'), subtitle: Text('Your uploaded files will appear here.'))),
      ],
    );
  }
}

class QuickTile extends StatelessWidget {
  const QuickTile({super.key, required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 145,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
          child: Column(children: [Icon(icon, size: 30), const SizedBox(height: 8), Text(label)]),
        ),
      ),
    );
  }
}
