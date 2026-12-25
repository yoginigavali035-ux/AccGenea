import '../core/json.dart';
import 'enums.dart';

class AuthUser {
  const AuthUser({
    required this.id,
    required this.email,
    required this.treeId,
    required this.rootPersonId,
    required this.membershipStatus,
    this.name = '',
    this.contactNumber = '',
    this.currentAddress = '',
    this.state = '',
    this.region = '',
    this.district = '',
    this.taluka = '',
    this.nativeVillage = '',
  });

  factory AuthUser.fromJson(Json json) {
    final directContact = (json['contactNumber'] as String? ?? '').trim();
    final mobile = (json['mobileNumber'] as String? ?? '').trim();
    final countryCode = (json['mobileCountryCode'] as String? ?? '').trim();
    final fallbackMobile = [
      if (countryCode.isNotEmpty) countryCode,
      if (mobile.isNotEmpty) mobile,
    ].join(' ').trim();

    return AuthUser(
      id: json['id'] as String,
      email: json['email'] as String? ?? '',
      treeId: json['treeId'] as String?,
      rootPersonId: json['rootPersonId'] as String?,
      membershipStatus: MembershipStatus.parse(json['membershipStatus']),
      name: json['name'] as String? ?? '',
      contactNumber:
          directContact.isNotEmpty ? directContact : fallbackMobile,
      currentAddress: json['currentAddress'] as String? ?? '',
      state: json['state'] as String? ?? '',
      region: json['region'] as String? ?? '',
      district: json['district'] as String? ?? '',
      taluka: json['taluka'] as String? ?? '',
      nativeVillage: json['nativeVillage'] as String? ?? '',
    );
  }

  final String id;
  final String email;
  final String? treeId;
  final String? rootPersonId;
  final MembershipStatus membershipStatus;
  final String name;
  final String contactNumber;
  final String currentAddress;
  final String state;
  final String region;
  final String district;
  final String taluka;
  final String nativeVillage;

  bool get hasTree =>
      membershipStatus == MembershipStatus.approved && rootPersonId != null;
}
