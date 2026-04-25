import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/home_card.dart';
import 'request_clearance_screen.dart';
import 'track_request_screen.dart';
import 'announcements_screen.dart';
import 'login_screen.dart';

const Color primaryBlue = Color(0xFF1565D8);

class HomeScreen extends StatelessWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BarangayClear'),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () async {
              await AuthService.logout();

              if (!context.mounted) {
                return;
              }

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF0F4EA8), Color(0xFF2E69C1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome, $userName',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Request, track, and receive your barangay clearance through a simple client portal.',
                  style: TextStyle(
                    color: Color(0xFFE9F1FC),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Services',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF163455),
            ),
          ),
          const SizedBox(height: 12),
          HomeCard(
            icon: Icons.description_outlined,
            title: 'Request Clearance',
            subtitle: 'Fill out your information and submit a new request.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RequestClearanceScreen(userName: userName),
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          HomeCard(
            icon: Icons.fact_check_outlined,
            title: 'Track Request',
            subtitle: 'Check the latest status of your submitted clearance.',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TrackRequestScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          HomeCard(
            icon: Icons.campaign_outlined,
            title: 'Announcements',
            subtitle: 'View updates and notices from the barangay office.',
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
    );
  }
}
