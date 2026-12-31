import '../core/api_client.dart';
import '../core/api_exception.dart';
import '../core/json.dart';
import '../models/family_tree.dart';

class TreeRepository {
  TreeRepository(this._api);
  final ApiClient _api;

  static const Duration _suggestionCacheTtl = Duration(minutes: 5);

  LocationMap? _locations;
  Future<LocationMap>? _inFlightLocations;

  final Map<String, ({LocationSuggestions data, DateTime fetchedAt})>
      _suggestionCache = {};
  final Map<String, Future<LocationSuggestions>> _inFlightSuggestions = {};

  /// The catalogue is static on the server, so it is fetched once unless
  /// [forceRefresh] is requested.
  Future<LocationMap> locations({bool forceRefresh = false}) {
    final cached = _locations;
    if (!forceRefresh && cached != null) return Future.value(cached);
    final pending = _inFlightLocations;
    if (pending != null) return pending;
    late final Future<LocationMap> future;
    future = _fetchLocations();
    _inFlightLocations = future;
    return future;
  }

  Future<LocationMap> _fetchLocations() async {
    try {
      final json = await _api.get('/api/tree/locations', authenticated: false);
      final parsed = parseLocations(json['locations']);
      _locations = parsed;
      return parsed;
    } finally {
      _inFlightLocations = null;
    }
  }

  String _suggestionKey({
    required String level,
    String query = '',
    String state = '',
    String region = '',
    String district = '',
    String taluka = '',
  }) =>
      '${level.trim().toLowerCase()}|${query.trim().toLowerCase()}|'
      '${state.trim().toLowerCase()}|${region.trim().toLowerCase()}|'
      '${district.trim().toLowerCase()}|${taluka.trim().toLowerCase()}';

  /// Returns fresh cached suggestions synchronously so pickers open instantly
  /// without unnecessary loading spinners.
  LocationSuggestions? cachedLocationSuggestions({
    required String level,
    String query = '',
    String state = '',
    String region = '',
    String district = '',
    String taluka = '',
  }) {
    final key = _suggestionKey(
      level: level,
      query: query,
      state: state,
      region: region,
      district: district,
      taluka: taluka,
    );
    final entry = _suggestionCache[key];
    if (entry == null) return null;
    if (DateTime.now().difference(entry.fetchedAt) > _suggestionCacheTtl) {
      _suggestionCache.remove(key);
      return null;
    }
    return entry.data;
  }

  void clearLocationCache() {
    _locations = null;
    _suggestionCache.clear();
  }

  /// Searches 5-level origin locations (`state`, `region`, `district`,
  /// `taluka`, `village`) with optional prefix/substring [query].
  ///
  /// Uses a short-lived TTL cache and deduplicates concurrent in-flight
  /// requests so repeated dropdown opens are instant unless [forceRefresh].
  Future<LocationSuggestions> suggestLocations({
    required String level,
    String query = '',
    String state = '',
    String region = '',
    String district = '',
    String taluka = '',
    bool forceRefresh = false,
  }) {
    final key = _suggestionKey(
      level: level,
      query: query,
      state: state,
      region: region,
      district: district,
      taluka: taluka,
    );
    if (!forceRefresh) {
      final cached = cachedLocationSuggestions(
        level: level,
        query: query,
        state: state,
        region: region,
        district: district,
        taluka: taluka,
      );
      if (cached != null) return Future.value(cached);
      final pending = _inFlightSuggestions[key];
      if (pending != null) return pending;
    }

    final future = _fetchAndCacheSuggestions(
      key: key,
      level: level,
      query: query,
      state: state,
      region: region,
      district: district,
      taluka: taluka,
    );
    _inFlightSuggestions[key] = future;
    return future;
  }

  Future<LocationSuggestions> _fetchAndCacheSuggestions({
    required String key,
    required String level,
    required String query,
    required String state,
    required String region,
    required String district,
    required String taluka,
  }) async {
    try {
      final json = await _api.get(
        '/api/locations/suggest',
        query: {
          'level': level,
          if (query.trim().isNotEmpty) 'q': query.trim(),
          if (state.trim().isNotEmpty) 'state': state.trim(),
          if (region.trim().isNotEmpty) 'region': region.trim(),
          if (district.trim().isNotEmpty) 'district': district.trim(),
          if (taluka.trim().isNotEmpty) 'taluka': taluka.trim(),
        },
        authenticated: false,
      );
      final parsed = LocationSuggestions.fromJson(json);
      _suggestionCache[key] = (data: parsed, fetchedAt: DateTime.now());
      return parsed;
    } finally {
      _inFlightSuggestions.remove(key);
    }
  }

  Future<TreeSearchResult> search({
    String state = '',
    String region = '',
    required String district,
    required String taluka,
    String? village,
    String? kul,
    String? gotra,
  }) async {
    final json = await _api.get(
      '/api/tree/search',
      query: {
        if (state.trim().isNotEmpty) 'state': state.trim(),
        if (region.trim().isNotEmpty) 'region': region.trim(),
        'district': district,
        'taluka': taluka,
        'village': ?blankToNull(village),
        'kul': ?blankToNull(kul),
        'gotra': ?blankToNull(gotra),
      },
    );
    return TreeSearchResult.fromJson(json);
  }

  Future<FamilyTree> getTree() async {
    final json = await _api.get('/api/tree');
    try {
      return FamilyTree.fromJson(json);
    } on FormatException {
      throw const ApiException(
        'Unexpected family tree response from server. Please try again.',
      );
    } on TypeError {
      throw const ApiException(
        'Unexpected family tree response from server. Please try again.',
      );
    }
  }

  Future<TreeDetails> updateDetails(TreeDetailsInput input) async {
    final json = await _api.patch('/api/tree/details', body: input.toJson());
    return TreeDetails.fromJson(json['tree'] as Json);
  }
}
