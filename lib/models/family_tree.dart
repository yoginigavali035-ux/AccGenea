import '../core/json.dart';
import 'person.dart';

/// District → taluka → villages.
typedef LocationMap = Map<String, Map<String, List<String>>>;

LocationMap parseLocations(Object? value) => {
  for (final district in (value as Json).entries)
    district.key: {
      for (final taluka in (district.value as Json).entries)
        taluka.key: List<String>.from(taluka.value as List),
    },
};

/// Response of GET /api/locations/suggest.
class LocationSuggestions {
  const LocationSuggestions({
    this.suggestions = const [],
    this.similar = const [],
  });

  factory LocationSuggestions.fromJson(Json json) => LocationSuggestions(
    suggestions: List<String>.from(json['suggestions'] as List? ?? const []),
    similar: List<String>.from(json['similar'] as List? ?? const []),
  );

  final List<String> suggestions;
  final List<String> similar;
}

class TreeDetails {
  const TreeDetails({
    required this.id,
    required this.name,
    required this.kul,
    required this.gotra,
    this.state = '',
    this.region = '',
    required this.district,
    required this.taluka,
    required this.nativeVillage,
  });

  factory TreeDetails.fromJson(Json json) => TreeDetails(
    id: parseId(json['id'] ?? json['_id']),
    name: json['name'] as String? ?? '',
    kul: json['kul'] as String? ?? '',
    gotra: json['gotra'] as String? ?? '',
    state: json['state'] as String? ?? '',
    region: json['region'] as String? ?? '',
    district: json['district'] as String? ?? '',
    taluka: json['taluka'] as String? ?? '',
    nativeVillage: json['nativeVillage'] as String? ?? '',
  );

  final String id;
  final String name;
  final String kul;
  final String gotra;
  final String state;
  final String region;
  final String district;
  final String taluka;
  final String nativeVillage;

  String get location =>
      [nativeVillage, taluka, district].where((s) => s.isNotEmpty).join(', ');
}

/// Family origin fields sent when creating or editing a tree.
class TreeDetailsInput {
  const TreeDetailsInput({
    this.name,
    this.kul = '',
    this.gotra = '',
    this.state = '',
    this.region = '',
    this.district = '',
    this.taluka = '',
    this.nativeVillage = '',
  });

  /// Only used by PATCH /api/tree/details.
  final String? name;
  final String kul;
  final String gotra;
  final String state;
  final String region;
  final String district;
  final String taluka;
  final String nativeVillage;

  Json toJson() => {
    'name': ?name?.trim(),
    'kul': kul.trim(),
    'gotra': gotra.trim(),
    if (state.trim().isNotEmpty) 'state': state.trim(),
    if (region.trim().isNotEmpty) 'region': region.trim(),
    'district': district.trim(),
    'taluka': taluka.trim(),
    'nativeVillage': nativeVillage.trim(),
  };
}

/// Response of GET /api/tree.
class FamilyTree {
  const FamilyTree({
    required this.treeId,
    required this.rootPersonId,
    required this.details,
    required this.people,
  });

  factory FamilyTree.fromJson(Json json) {
    final rawTree = json['tree'];
    if (rawTree != null && rawTree is! Json) {
      throw const FormatException('Invalid tree details payload.');
    }
    return FamilyTree(
      treeId: parseOptionalId(json['treeId']),
      rootPersonId: parseOptionalId(json['rootPersonId']),
      details: rawTree is Json ? TreeDetails.fromJson(rawTree) : null,
      people: parseList(json['people'], Person.fromJson),
    );
  }

  final String? treeId;
  final String? rootPersonId;
  final TreeDetails? details;

  /// Sorted by the server: oldest date of birth first.
  final List<Person> people;
}

/// Anonymous tree summary from the village search.
class TreeSearchSummary {
  const TreeSearchSummary({
    required this.treeId,
    required this.kul,
    required this.gotra,
    required this.district,
    required this.taluka,
    required this.nativeVillage,
    required this.generationCount,
  });

  factory TreeSearchSummary.fromJson(Json json) => TreeSearchSummary(
    treeId: parseId(json['treeId'] ?? json['id'] ?? json['_id']),
    kul: json['kul'] as String? ?? '',
    gotra: json['gotra'] as String? ?? '',
    district: json['district'] as String? ?? '',
    taluka: json['taluka'] as String? ?? '',
    nativeVillage: json['nativeVillage'] as String? ?? '',
    generationCount: json['generationCount'] as int? ?? 0,
  );

  final String treeId;
  final String kul;
  final String gotra;
  final String district;
  final String taluka;
  final String nativeVillage;
  final int generationCount;
}

/// Response of GET /api/tree/search.
class TreeSearchResult {
  const TreeSearchResult({required this.matches, required this.nearbyMatches});

  factory TreeSearchResult.fromJson(Json json) => TreeSearchResult(
    matches: parseList(json['matches'], TreeSearchSummary.fromJson),
    nearbyMatches: parseList(json['nearbyMatches'], TreeSearchSummary.fromJson),
  );

  final List<TreeSearchSummary> matches;
  final List<TreeSearchSummary> nearbyMatches;
}
