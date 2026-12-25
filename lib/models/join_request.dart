import '../core/json.dart';
import 'enums.dart';

/// Pending request shown to the approver (GET /api/join-requests).
class JoinRequestItem {
  const JoinRequestItem({
    required this.id,
    required this.personId,
    required this.personName,
    required this.requesterEmail,
    required this.isTreeJoin,
    required this.createdAt,
  });

  factory JoinRequestItem.fromJson(Json json) => JoinRequestItem(
    id: json['id'] as String,
    personId: json['personId'] as String?,
    personName: json['personName'] as String,
    requesterEmail: json['requesterEmail'] as String,
    isTreeJoin: json['isTreeJoin'] as bool? ?? false,
    createdAt: parseTimestamp(json['createdAt']),
  );

  final String id;

  /// Null when the requester joins the tree without claiming a record.
  final String? personId;
  final String personName;
  final String requesterEmail;
  final bool isTreeJoin;
  final DateTime? createdAt;
}

/// Response of POST /api/join-requests.
class CreatedJoinRequest {
  const CreatedJoinRequest({
    required this.id,
    required this.treeId,
    required this.personId,
    required this.status,
    required this.membershipStatus,
  });

  factory CreatedJoinRequest.fromJson(Json json) {
    final request = json['joinRequest'] as Json;
    return CreatedJoinRequest(
      // A repeated request returns the raw database document, with `_id`.
      id: (request['id'] ?? request['_id']) as String,
      treeId: request['treeId'] as String,
      personId: request['personId'] as String?,
      status: request['status'] as String,
      membershipStatus: MembershipStatus.parse(json['membershipStatus']),
    );
  }

  final String id;
  final String treeId;
  final String? personId;
  final String status;
  final MembershipStatus membershipStatus;
}
