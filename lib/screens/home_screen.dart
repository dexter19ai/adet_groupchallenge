import 'package:flutter/material.dart';
import '../widgets/home_card.dart';
import 'request_clearance_screen.dart';
import 'track_request_screen.dart';
import 'announcements_screen.dart';

const Color primaryBlue = Color(0xFF1565D8);

class HomeScreen extends StatelessWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello, $userName!'),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            HomeCard(
              icon: Icons.description,
              title: 'Request Clearance',
              subtitle: 'Fill out a form to request barangay clearance.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RequestClearanceScreen(userName: userName),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            HomeCard(
              icon: Icons.assignment,
              title: 'Track Request',
              subtitle: 'View the status of your request.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TrackRequestScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            HomeCard(
              icon: Icons.campaign,
              title: 'Announcements',
              subtitle: 'Read the latest announcements.',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AnnouncementsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}