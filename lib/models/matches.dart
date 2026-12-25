import '../core/json.dart';
import 'enums.dart';

/// Unclaimed record that may be the new user (POST /api/people/match).
class OnboardingMatch {
  const OnboardingMatch({
    required this.personId,
    required this.name,
    required this.dateOfBirth,
    required this.birthplace,
    required this.fatherName,
    required this.kul,
    required this.gotra,
    required this.district,
    required this.taluka,
    required this.nativeVillage,
  });

  factory OnboardingMatch.fromJson(Json json) => OnboardingMatch(
    personId: json['personId'] as String,
    name: json['name'] as String,
    dateOfBirth: parseDateOnly(json['dateOfBirth']),
    birthplace: json['birthplace'] as String? ?? '',
    fatherName: json['fatherName'] as String?,
    kul: json['kul'] as String? ?? '',
    gotra: json['gotra'] as String? ?? '',
    district: json['district'] as String? ?? '',
    taluka: json['taluka'] as String? ?? '',
    nativeVillage: json['nativeVillage'] as String? ?? '',
  );

  final String personId;
  final String name;
  final DateTime? dateOfBirth;
  final String birthplace;
  final String? fatherName;
  final String kul;
  final String gotra;
  final String district;
  final String taluka;
  final String nativeVillage;
}

/// Same-name person in the tree (GET /api/people/duplicates).
class DuplicateMatch {
  const DuplicateMatch({
    required this.id,
    required this.name,
    required this.gender,
    required this.dateOfBirth,
    required this.birthplace,
    required this.parents,
    required this.spouses,
  });

  factory DuplicateMatch.fromJson(Json json) => DuplicateMatch(
    id: json['id'] as String,
    name: json['name'] as String,
    gender: Gender.parse(json['gender']),
    dateOfBirth: parseDateOnly(json['dateOfBirth']),
    birthplace: json['birthplace'] as String? ?? '',
    parents: parseList(json['parents'], NamedParent.fromJson),
    spouses: parseList(json['spouses'], NamedPerson.fromJson),
  );

  final String id;
  final String name;
  final Gender gender;
  final DateTime? dateOfBirth;
  final String birthplace;
  final List<NamedParent> parents;
  final List<NamedPerson> spouses;
}

class NamedPerson {
  const NamedPerson({required this.id, required this.name});

  factory NamedPerson.fromJson(Json json) =>
      NamedPerson(id: json['id'] as String, name: json['name'] as String);

  final String id;
  final String name;
}

class NamedParent extends NamedPerson {
  const NamedParent({
    required super.id,
    required super.name,
    required this.type,
  });

  factory NamedParent.fromJson(Json json) => NamedParent(
    id: json['id'] as String,
    name: json['name'] as String,
    type: ParentType.parse(json['type']),
  );

  final ParentType type;
}
