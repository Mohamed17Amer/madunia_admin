
import 'package:cloud_firestore/cloud_firestore.dart';

/// Enhanced data class for monthly debit templates with user group support
class MonthlyDebitTemplate {
  final String id;
  final String recordName;
  final double recordMoneyValue;
  final String status;
  final bool isActive;
  final bool applyToAllUsers; // ✅ NEW: Whether this applies to all users
  final List<String> userGroups; // ✅ NEW: Which user groups this applies to
  final List<String> specificUserIds; // ✅ NEW: Specific user IDs this applies to
  final DateTime? createdAt;
  final Map<String, dynamic>? additionalFields;

  const MonthlyDebitTemplate({
    required this.id,
    required this.recordName,
    required this.recordMoneyValue,
    required this.status,
    required this.isActive,
    this.applyToAllUsers = true,
    this.userGroups = const [],
    this.specificUserIds = const [],
    this.createdAt,
    this.additionalFields,
  });

  factory MonthlyDebitTemplate.fromMap(Map<String, dynamic> map, String id) {
    return MonthlyDebitTemplate(
      id: id,
      recordName: map['recordName'] ?? '',
      recordMoneyValue: (map['recordMoneyValue'] ?? 0.0).toDouble(),
      status: map['status'] ?? '',
      isActive: map['isActive'] ?? true,
      applyToAllUsers: map['applyToAllUsers'] ?? true,
      userGroups: List<String>.from(map['userGroups'] ?? []),
      specificUserIds: List<String>.from(map['specificUserIds'] ?? []),
      createdAt: map['createdAt'] != null ? (map['createdAt'] as Timestamp).toDate() : null,
      additionalFields: map['additionalFields'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'recordName': recordName,
      'recordMoneyValue': recordMoneyValue,
      'status': status,
      'isActive': isActive,
      'applyToAllUsers': applyToAllUsers,
      'userGroups': userGroups,
      'specificUserIds': specificUserIds,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
      if (additionalFields != null) 'additionalFields': additionalFields,
    };
  }

  /// Get target description for this template
  String get targetDescription {
    if (applyToAllUsers) return 'All Users';
    if (specificUserIds.isNotEmpty && userGroups.isNotEmpty) {
      return 'Groups: ${userGroups.join(', ')} + ${specificUserIds.length} specific users';
    }
    if (specificUserIds.isNotEmpty) return '${specificUserIds.length} specific users';
    if (userGroups.isNotEmpty) return 'Groups: ${userGroups.join(', ')}';
    return 'No targets defined';
  }

  @override
  String toString() {
    return 'MonthlyDebitTemplate(id: $id, recordName: $recordName, target: $targetDescription)';
  }
}
