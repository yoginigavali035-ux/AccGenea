import '../core/json.dart';
import 'enums.dart';

class ParentLink {
  const ParentLink({required this.personId, required this.type});

  factory ParentLink.fromJson(Json json) => ParentLink(
    personId: parseId(json['personId'] ?? json['person']),
    type: ParentType.parse(json['type']),
  );

  final String personId;
  final ParentType type;
}

/// "asha patil" becomes "Asha Patil". Text that already has capitals, or a
/// script without them, is returned unchanged.
String capitalizeWords(String text) => text != text.toLowerCase()
    ? text
    : text.replaceAllMapped(
        RegExp(r'(^|[\s/-])(\S)'),
        (m) => '${m[1]}${m[2]!.toUpperCase()}',
      );

/// Calculates whole calendar years between [dateOfBirth] and [atDate] (or today),
/// returning null when dates are missing or inverted.
int? calculateAgeYears(DateTime? dateOfBirth, {DateTime? atDate, DateTime? now}) {
  if (dateOfBirth == null) return null;
  final end = atDate ?? now ?? DateTime.now();
  var years = end.year - dateOfBirth.year;
  if (end.month < dateOfBirth.month ||
      (end.month == dateOfBirth.month && end.day < dateOfBirth.day)) {
    years--;
  }
  return years < 0 ? null : years;
}

/// A family member as returned by the people and tree endpoints.
class Person {
  const Person({
    required this.id,
    required this.name,
    this.gender = Gender.unspecified,
    this.dateOfBirth,
    this.birthplace = '',
    this.marriageDate,
    this.deathDate,
    this.isAlive = true,
    this.currentPlace = '',
    this.contactNumber = '',
    this.email = '',
    this.currentAddress = '',
    this.notes = '',
    this.maidenName = '',
    this.parentsVillage = '',
    this.nativeVillage = '',
    this.kul = '',
    this.gotra = '',
    this.photoUrl = '',
    this.parents = const [],
    this.spouses = const [],
    this.createdAt,
    this.updatedAt,
    this.isClaimed = false,
    this.canEdit = false,
    this.canDelete = false,
    this.level,
    this.generation,
    this.relationToUser,
    this.isSelf = false,
    this.hasContactNumber = false,
    this.hasCurrentAddress = false,
    this.hasNativeVillage = false,
    this.hasKul = false,
    this.hasGotra = false,
  });

  factory Person.fromJson(Json json) {
    final directContact = (json['contactNumber'] as String? ?? '').trim();
    final phone = (json['phone'] as String? ?? '').trim();
    final directAddress = (json['currentAddress'] as String? ?? '').trim();
    final address = (json['address'] as String? ?? '').trim();

    final id = parseId(json['id'] ?? json['_id']);
    if (id.isEmpty) {
      throw const FormatException('Missing person identifier.');
    }
    final rawSpouses = json['spouses'];
    final spouseIds = <String>[
      if (rawSpouses is List)
        for (final entry in rawSpouses) ?parseOptionalId(entry),
    ];

    final deathDate = parseDateOnly(json['deathDate']);
    final isAlive = deathDate != null
        ? false
        : (json['isAlive'] as bool? ?? true);

    return Person(
      id: id,
      name: json['name'] as String? ?? '',
      gender: Gender.parse(json['gender']),
      dateOfBirth: parseDateOnly(json['dateOfBirth']),
      birthplace: json['birthplace'] as String? ?? '',
      marriageDate: parseDateOnly(json['marriageDate']),
      deathDate: deathDate,
      isAlive: isAlive,
      currentPlace: json['currentPlace'] as String? ?? '',
      contactNumber: directContact.isNotEmpty ? directContact : phone,
      email: (json['email'] as String? ?? '').trim(),
      currentAddress: directAddress.isNotEmpty ? directAddress : address,
      notes: json['notes'] as String? ?? '',
      maidenName: json['maidenName'] as String? ?? '',
      parentsVillage: json['parentsVillage'] as String? ?? '',
      nativeVillage: json['nativeVillage'] as String? ?? '',
      kul: json['kul'] as String? ?? '',
      gotra: json['gotra'] as String? ?? '',
      photoUrl: json['photoUrl'] as String? ?? '',
      parents: parseList(json['parents'], ParentLink.fromJson),
      spouses: spouseIds,
      createdAt: parseTimestamp(json['createdAt']),
      updatedAt: parseTimestamp(json['updatedAt']),
      isClaimed: json['isClaimed'] as bool? ?? false,
      canEdit: json['canEdit'] as bool? ?? false,
      canDelete: json['canDelete'] as bool? ?? false,
      level: (json['level'] as num?)?.toInt(),
      generation: (json['generation'] as num?)?.toInt(),
      relationToUser: json['relationToUser'] as String?,
      isSelf: json['isSelf'] as bool? ?? false,
      hasContactNumber:
          json.containsKey('contactNumber') || json.containsKey('phone'),
      hasCurrentAddress:
          json.containsKey('currentAddress') || json.containsKey('address'),
      hasNativeVillage: json.containsKey('nativeVillage'),
      hasKul: json.containsKey('kul'),
      hasGotra: json.containsKey('gotra'),
    );
  }

  final String id;
  final String name;

  /// [name] for display. Names typed entirely in small letters are shown with
  /// capitals; the stored name is not changed.
  String get displayName => capitalizeWords(name);
  final Gender gender;
  final DateTime? dateOfBirth;
  final String birthplace;
  final DateTime? marriageDate;
  final DateTime? deathDate;
  final bool isAlive;

  bool get isDeceased => !isAlive;
  LifeStatus get lifeStatus => isAlive ? LifeStatus.alive : LifeStatus.deceased;

  /// Living members compute current age from DOB; deceased members compute
  /// age at death only when both DOB and death date are recorded.
  int? ageYears({DateTime? now}) {
    if (isAlive) return calculateAgeYears(dateOfBirth, now: now);
    if (deathDate == null) return null;
    return calculateAgeYears(dateOfBirth, atDate: deathDate);
  }

  final String currentPlace;
  final String contactNumber;
  final String email;
  final String currentAddress;
  final String notes;
  final String maidenName;
  final String parentsVillage;
  final String nativeVillage;
  final String kul;
  final String gotra;
  final String photoUrl;
  final List<ParentLink> parents;

  bool get hasPhoto => photoUrl.isNotEmpty;

  /// Person ids.
  final List<String> spouses;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isClaimed;
  final bool canEdit;
  final bool canDelete;

  // Calculated by the server, only present in GET /api/tree.
  final int? level;
  final int? generation;
  final String? relationToUser;
  final bool isSelf;

  // Whether the server explicitly included these per-person fields in JSON.
  final bool hasContactNumber;
  final bool hasCurrentAddress;
  final bool hasNativeVillage;
  final bool hasKul;
  final bool hasGotra;

  /// This record with the tree-only fields of [other], used when a single
  /// person is refreshed through GET /api/people/:id.
  Person withTreeFieldsOf(Person other) => Person(
    id: id,
    name: name,
    gender: gender,
    dateOfBirth: dateOfBirth,
    birthplace: birthplace,
    marriageDate: marriageDate,
    deathDate: deathDate,
    isAlive: isAlive,
    currentPlace: currentPlace,
    contactNumber: contactNumber,
    email: email,
    currentAddress: currentAddress,
    notes: notes,
    maidenName: maidenName,
    parentsVillage: parentsVillage,
    nativeVillage: nativeVillage,
    kul: kul,
    gotra: gotra,
    photoUrl: photoUrl,
    parents: parents,
    spouses: spouses,
    createdAt: createdAt,
    updatedAt: updatedAt,
    isClaimed: isClaimed,
    canEdit: canEdit,
    canDelete: canDelete,
    level: other.level,
    generation: other.generation,
    relationToUser: other.relationToUser,
    isSelf: other.isSelf,
    hasContactNumber: hasContactNumber,
    hasCurrentAddress: hasCurrentAddress,
    hasNativeVillage: hasNativeVillage,
    hasKul: hasKul,
    hasGotra: hasGotra,
  );

  /// Returns a copy with [generation] applied while preserving all other fields.
  Person withGeneration(int? generation) => Person(
    id: id,
    name: name,
    gender: gender,
    dateOfBirth: dateOfBirth,
    birthplace: birthplace,
    marriageDate: marriageDate,
    deathDate: deathDate,
    isAlive: isAlive,
    currentPlace: currentPlace,
    contactNumber: contactNumber,
    email: email,
    currentAddress: currentAddress,
    notes: notes,
    maidenName: maidenName,
    parentsVillage: parentsVillage,
    nativeVillage: nativeVillage,
    kul: kul,
    gotra: gotra,
    photoUrl: photoUrl,
    parents: parents,
    spouses: spouses,
    createdAt: createdAt,
    updatedAt: updatedAt,
    isClaimed: isClaimed,
    canEdit: canEdit,
    canDelete: canDelete,
    level: level,
    generation: generation,
    relationToUser: relationToUser,
    isSelf: isSelf,
    hasContactNumber: hasContactNumber,
    hasCurrentAddress: hasCurrentAddress,
    hasNativeVillage: hasNativeVillage,
    hasKul: hasKul,
    hasGotra: hasGotra,
  );
}

/// The editable person fields accepted by the create and update endpoints.
class PersonInput {
  const PersonInput({
    required this.name,
    this.gender = Gender.unspecified,
    this.dateOfBirth,
    this.birthplace = '',
    this.marriageDate,
    this.deathDate,
    this.isAlive = true,
    this.currentPlace = '',
    this.contactNumber = '',
    this.email = '',
    this.currentAddress = '',
    this.notes = '',
    this.maidenName = '',
    this.parentsVillage = '',
    this.nativeVillage = '',
    this.kul = '',
    this.gotra = '',
  });

  final String name;
  final Gender gender;
  final DateTime? dateOfBirth;
  final String birthplace;
  final DateTime? marriageDate;
  final DateTime? deathDate;
  final bool isAlive;
  final String currentPlace;
  final String contactNumber;
  final String email;
  final String currentAddress;
  final String notes;
  final String maidenName;
  final String parentsVillage;
  final String nativeVillage;
  final String kul;
  final String gotra;

  /// Every field, so that emptied ones are cleared by PATCH /api/people/:id.
  /// Sends both (`contactNumber` / `phone`, `currentAddress` / `address`) so it
  /// works seamlessly with both the live server (`06bb821`) and updated backend.
  Json toJson() => {
    'name': name.trim(),
    'gender': gender.value,
    'dateOfBirth': formatDateOnly(dateOfBirth),
    'birthplace': birthplace.trim(),
    'marriageDate': formatDateOnly(marriageDate),
    'deathDate': isAlive ? null : formatDateOnly(deathDate),
    'isAlive': isAlive,
    'currentPlace': currentPlace.trim(),
    'contactNumber': contactNumber.trim(),
    'phone': contactNumber.trim(),
    'email': email.trim(),
    'currentAddress': currentAddress.trim(),
    'address': currentAddress.trim(),
    'notes': notes.trim(),
    'maidenName': maidenName.trim(),
    'parentsVillage': parentsVillage.trim(),
    'nativeVillage': nativeVillage.trim(),
    'kul': kul.trim(),
    'gotra': gotra.trim(),
  };
}

/// Response of POST /api/people/self.
class SelfProfile {
  const SelfProfile({
    required this.person,
    required this.rootPersonId,
    required this.treeId,
  });

  factory SelfProfile.fromJson(Json json) => SelfProfile(
    person: Person.fromJson(json['person'] as Json),
    rootPersonId: json['rootPersonId'] as String,
    treeId: json['treeId'] as String,
  );

  final Person person;
  final String rootPersonId;
  final String treeId;
}

/// Response of POST /api/people/relative.
class AddRelativeResult {
  const AddRelativeResult({
    required this.person,
    required this.target,
    required this.createdNew,
  });

  factory AddRelativeResult.fromJson(Json json) => AddRelativeResult(
    person: Person.fromJson(json['person'] as Json),
    target: Person.fromJson(json['target'] as Json),
    createdNew: json['createdNew'] as bool,
  );

  final Person person;
  final Person target;
  final bool createdNew;
}
