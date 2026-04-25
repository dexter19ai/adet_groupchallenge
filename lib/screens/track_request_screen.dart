import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/request_service.dart';
import 'home_screen.dart';

const Color primaryBlue = Color(0xFF1565D8);

class TrackRequestScreen extends StatefulWidget {
  const TrackRequestScreen({
    super.key,
    this.showSuccessMessage = false,
  });

  final bool showSuccessMessage;

  @override
  State<TrackRequestScreen> createState() => _TrackRequestScreenState();
}

class _TrackRequestScreenState extends State<TrackRequestScreen> {
  late Future<List<ClearanceRequest>> _requestsFuture;

  @override
  void initState() {
    super.initState();
    _requestsFuture = RequestService.getRequestsForActiveUser();

    if (widget.showSuccessMessage) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Request submitted. You can now track it here.'),
          ),
        );
      });
    }
  }

  Future<void> _goBack() async {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
      return;
    }

    final activeUser = await AuthService.getActiveUser();
    if (!mounted) {
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(
          userName: activeUser?.fullName ?? 'Resident',
        ),
      ),
    );
  }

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
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goBack,
        ),
        title: const Text('Track Request'),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<ClearanceRequest>>(
        future: _requestsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          final requests = snapshot.data ?? <ClearanceRequest>[];

          if (requests.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No requests yet. Submit a clearance request first to see it here.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFD8E4F5)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Request Status Guide',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF163455),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Pending requests are under review. You can monitor the latest status of each submission here.',
                      style: TextStyle(
                        color: Color(0xFF5B6E87),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ...requests.map((request) {
                final color = getStatusColor(request.status);
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Request ID',
                                    style: TextStyle(
                                      color: Color(0xFF5B6E87),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    request.id,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Color(0xFF163455),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                request.status,
                                style: TextStyle(
                                  color: color,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _RequestInfoRow(
                          label: 'Date Requested',
                          value: request.dateRequested,
                        ),
                        const SizedBox(height: 10),
                        _RequestInfoRow(
                          label: 'Resident Name',
                          value: request.fullName,
                        ),
                        const SizedBox(height: 10),
                        _RequestInfoRow(
                          label: 'Purpose',
                          value: request.purpose,
                        ),
                        const SizedBox(height: 10),
                        _RequestInfoRow(
                          label: 'Address',
                          value: request.address,
                        ),
                        if (request.notes.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          _RequestInfoRow(
                            label: 'Notes',
                            value: request.notes,
                          ),
                        ],
                        const SizedBox(height: 18),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F8FD),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text(
                            'Please wait for the barangay office to review and update your request status.',
                            style: TextStyle(
                              color: Color(0xFF5B6E87),
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

class _RequestInfoRow extends StatelessWidget {
  const _RequestInfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF5B6E87),
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: const TextStyle(
              color: Color(0xFF163455),
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}
