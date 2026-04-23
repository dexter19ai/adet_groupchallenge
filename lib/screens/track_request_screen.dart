import 'package:flutter/material.dart';

const Color primaryBlue = Color(0xFF1565D8);

class TrackRequestScreen extends StatelessWidget {
  const TrackRequestScreen({super.key});

  Color getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return Colors.orange;
      case 'Approved':
        return Colors.blue;
      case 'Ready for Pickup':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final requests = [
      {
        'id': 'BRGY-2024-0001',
        'date': 'May 20, 2024',
        'status': 'Pending',
      },
      {
        'id': 'BRGY-2024-0002',
        'date': 'May 18, 2024',
        'status': 'Approved',
      },
      {
        'id': 'BRGY-2024-0003',
        'date': 'May 15, 2024',
        'status': 'Ready for Pickup',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Request'),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: requests.length,
        itemBuilder: (context, index) {
          final request = requests[index];
          final status = request['status']!;
          final color = getStatusColor(status);

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              title: Text(
                request['id']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Date Requested: ${request['date']}'),
              trailing: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}