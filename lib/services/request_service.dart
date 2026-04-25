import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'auth_service.dart';

class ClearanceRequest {
  const ClearanceRequest({
    required this.id,
    required this.fullName,
    required this.address,
    required this.purpose,
    required this.notes,
    required this.dateRequested,
    required this.status,
  });

  final String id;
  final String fullName;
  final String address;
  final String purpose;
  final String notes;
  final String dateRequested;
  final String status;

  ClearanceRequest copyWith({
    String? id,
    String? fullName,
    String? address,
    String? purpose,
    String? notes,
    String? dateRequested,
    String? status,
  }) {
    return ClearanceRequest(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      address: address ?? this.address,
      purpose: purpose ?? this.purpose,
      notes: notes ?? this.notes,
      dateRequested: dateRequested ?? this.dateRequested,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'address': address,
      'purpose': purpose,
      'notes': notes,
      'dateRequested': dateRequested,
      'status': status,
    };
  }

  factory ClearanceRequest.fromJson(Map<String, dynamic> json) {
    return ClearanceRequest(
      id: json['id'] as String? ?? '',
      fullName: json['fullName'] as String? ?? '',
      address: json['address'] as String? ?? '',
      purpose: json['purpose'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      dateRequested: json['dateRequested'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );
  }
}

class RequestService {
  RequestService._();

  static const List<String> statuses = <String>[
    'Pending',
    'Approved',
    'Ready for Pickup',
  ];

  static String _storageKeyFor(String email) => 'requests_${email.toLowerCase()}';

  static Future<List<ClearanceRequest>> getRequestsForActiveUser() async {
    final activeUser = await AuthService.getActiveUser();
    if (activeUser == null) {
      return <ClearanceRequest>[];
    }

    final prefs = await SharedPreferences.getInstance();
    final rawRequests =
        prefs.getStringList(_storageKeyFor(activeUser.email)) ?? <String>[];

    return rawRequests
        .map((rawRequest) => ClearanceRequest.fromJson(jsonDecode(rawRequest)))
        .toList()
        .reversed
        .toList(growable: false);
  }

  static Future<ClearanceRequest> submitRequest({
    required String fullName,
    required String address,
    required String purpose,
    required String notes,
  }) async {
    final activeUser = await AuthService.getActiveUser();
    if (activeUser == null) {
      throw StateError('No active user session.');
    }

    final prefs = await SharedPreferences.getInstance();
    final key = _storageKeyFor(activeUser.email);
    final existing = prefs.getStringList(key) ?? <String>[];
    final now = DateTime.now();
    final request = ClearanceRequest(
      id: _buildRequestId(now),
      fullName: fullName.trim(),
      address: address.trim(),
      purpose: purpose.trim(),
      notes: notes.trim(),
      dateRequested: _formatDate(now),
      status: 'Pending',
    );

    final updated = List<String>.from(existing)
      ..add(jsonEncode(request.toJson()));
    await prefs.setStringList(key, updated);

    return request;
  }

  static Future<void> updateRequestStatus({
    required String requestId,
    required String status,
  }) async {
    final activeUser = await AuthService.getActiveUser();
    if (activeUser == null) {
      throw StateError('No active user session.');
    }

    final prefs = await SharedPreferences.getInstance();
    final key = _storageKeyFor(activeUser.email);
    final rawRequests = prefs.getStringList(key) ?? <String>[];

    final updatedRequests = rawRequests.map((rawRequest) {
      final request = ClearanceRequest.fromJson(jsonDecode(rawRequest));
      if (request.id != requestId) {
        return rawRequest;
      }

      return jsonEncode(request.copyWith(status: status).toJson());
    }).toList(growable: false);

    await prefs.setStringList(key, updatedRequests);
  }

  static String _buildRequestId(DateTime now) {
    final year = now.year.toString();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    final millis = (now.millisecond + now.second * 1000)
        .toString()
        .padLeft(5, '0');
    return 'BRGY-$year$month$day-$millis';
  }

  static String _formatDate(DateTime now) {
    const months = <String>[
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }
}
