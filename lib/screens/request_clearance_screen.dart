import 'package:flutter/material.dart';
import 'success_screen.dart';

const Color primaryBlue = Color(0xFF1565D8);

class RequestClearanceScreen extends StatefulWidget {
  final String userName;

  const RequestClearanceScreen({super.key, required this.userName});

  @override
  State<RequestClearanceScreen> createState() =>
      _RequestClearanceScreenState();
}

class _RequestClearanceScreenState extends State<RequestClearanceScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  String? selectedPurpose;

  final List<String> purposes = [
    'Employment',
    'School Requirement',
    'Business Permit',
    'Valid ID',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    fullNameController.text = widget.userName;
  }

  void submitRequest() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SuccessScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request Clearance'),
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: fullNameController,
              decoration: InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: addressController,
              decoration: InputDecoration(
                labelText: 'Address',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedPurpose,
              decoration: InputDecoration(
                labelText: 'Purpose',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: purposes.map((purpose) {
                return DropdownMenuItem(
                  value: purpose,
                  child: Text(purpose),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedPurpose = value;
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Additional Notes',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: submitRequest,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBlue,
                ),
                child: const Text(
                  'Submit Request',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}