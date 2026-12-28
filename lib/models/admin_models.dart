import '../core/json.dart';
import 'person.dart';

class AdminCreatedBy {
  const AdminCreatedBy({
    this.name = '',
    this.email = '',
    this.mobileE164 = '',
  });

  factory AdminCreatedBy.fromJson(Json json) => AdminCreatedBy(
    name: json['name'] as String? ?? '',
    email: json['email'] as String? ?? '',
    mobileE164: json['mobileE164'] as String? ?? '',
  );

  final String name;
  final String email;
  final String mobileE164;

  String get displayContact {
    if (email.isNotEmpty) return email;
    if (mobileE164.isNotEmpty) return mobileE164;
    return name;
  }
}

class AdminHierarchy {
  const AdminHierarchy({
    required this.id,
    required this.name,
    this.kul = '',
    this.gotra = '',
    this.district = '',
    this.taluka = '',
    this.nativeVillage = '',
    this.memberCount = 0,
    this.generationCount = 0,
    this.userCount = 0,
    this.isBlocked = false,
    this.createdBy,
  });

  factory AdminHierarchy.fromJson(Json json) {
    final creator = json['createdBy'];
    return AdminHierarchy(
      id: (json['id'] ?? json['_id']) as String,
      name: json['name'] as String? ?? '',
      kul: json['kul'] as String? ?? '',
      gotra: json['gotra'] as String? ?? '',
      district: json['district'] as String? ?? '',
      taluka: json['taluka'] as String? ?? '',
      nativeVillage: json['nativeVillage'] as String? ?? '',
      memberCount: (json['memberCount'] as num?)?.toInt() ?? 0,
      generationCount: (json['generationCount'] as num?)?.toInt() ?? 0,
      userCount: (json['userCount'] as num?)?.toInt() ?? 0,
      isBlocked: json['isBlocked'] as bool? ?? false,
      createdBy: creator is Json ? AdminCreatedBy.fromJson(creator) : null,
    );
  }

  final String id;
  final String name;
  final String kul;
  final String gotra;
  final String district;
  final String taluka;
  final String nativeVillage;
  final int memberCount;
  final int generationCount;
  final int userCount;
  final bool isBlocked;
  final AdminCreatedBy? createdBy;

  String get displayName => kul.trim().isNotEmpty ? '${kul.trim()} Family' : name;

  String get location =>
      [nativeVillage, taluka, district].where((s) => s.trim().isNotEmpty).join(', ');
}

class AdminUserTree {
  const AdminUserTree({
    required this.id,
    required this.name,
    this.kul = '',
  });

  factory AdminUserTree.fromJson(Json json) => AdminUserTree(
    id: (json['id'] ?? json['_id'] ?? '').toString(),
    name: json['name'] as String? ?? '',
    kul: json['kul'] as String? ?? '',
  );

  final String id;
  final String name;
  final String kul;

  String get displayName => kul.trim().isNotEmpty ? '${kul.trim()} Family' : name;
}

class AdminUser {
  const AdminUser({
    required this.id,
    this.name = '',
    this.email = '',
    this.mobileE164 = '',
    this.role = 'user',
    this.hasPassword = false,
    this.isBlocked = false,
    this.tree,
  });

  factory AdminUser.fromJson(Json json) {
    final rawTree = json['tree'];
    final rawRole = (json['role'] as String? ?? 'user').trim().toLowerCase();
    return AdminUser(
      id: (json['id'] ?? json['_id']) as String,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      mobileE164: json['mobileE164'] as String? ?? '',
      role: rawRole.isEmpty ? 'user' : rawRole,
      hasPassword: json['hasPassword'] as bool? ?? false,
      isBlocked: json['isBlocked'] as bool? ?? false,
      tree: rawTree is Json ? AdminUserTree.fromJson(rawTree) : null,
    );
  }

  final String id;
  final String name;
  final String email;
  final String mobileE164;
  final String role;
  final bool hasPassword;
  final bool isBlocked;
  final AdminUserTree? tree;

  bool get isAdmin => role == 'admin';

  String get displayName => name.trim().isNotEmpty ? name.trim() : 'Unnamed';

  String get primaryContact {
    if (email.trim().isNotEmpty) return email.trim();
    if (mobileE164.trim().isNotEmpty) return mobileE164.trim();
    return '—';
  }
}

class AdminHierarchyGraph {
  const AdminHierarchyGraph({
    required this.tree,
    required this.people,
  });

  factory AdminHierarchyGraph.fromJson(Json json) => AdminHierarchyGraph(
    tree: AdminHierarchy.fromJson(json['tree'] as Json),
    people: parseList(json['people'], Person.fromJson),
  );

  final AdminHierarchy tree;
  final List<Person> people;
}

class AdminPasswordCheckResult {
  const AdminPasswordCheckResult({
    required this.hasPassword,
    required this.matches,
  });

  factory AdminPasswordCheckResult.fromJson(Json json) =>
      AdminPasswordCheckResult(
        hasPassword: json['hasPassword'] as bool? ?? false,
        matches: json['matches'] as bool? ?? false,
      );

  final bool hasPassword;
  final bool matches;
}
