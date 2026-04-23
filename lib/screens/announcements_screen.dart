import 'package:flutter/material.dart';

const Color primaryBlue = Color(0xFF1565D8);

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final announcements = [
      {
        'title': 'Barangay Office Schedule',
        'desc': 'The office will be closed on Friday.',
        'date': 'May 20, 2024',
      },
      {
        'title': 'Community Clean-Up Drive',
        'desc': 'Join us this Saturday at 7:00 AM.',
        'date': 'May 18, 2024',
      },
      {
        'title': 'Water Service Maintenance',
        'desc': 'Water service maintenance will occur this week.',
        'date': 'May 15, 2024',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Announcements'),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          final item = announcements[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: primaryBlue,
                child: Icon(Icons.campaign, color: Colors.white),
              ),
              title: Text(
                item['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item['desc']!),
              trailing: Text(
                item['date']!,
                style: const TextStyle(fontSize: 12),
              ),
            ),
          );
        },
      ),
    );
  }
}