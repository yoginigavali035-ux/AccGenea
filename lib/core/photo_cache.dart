import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'api_client.dart';

/// In-memory and disk cache for authenticated member profile photographs.
class PhotoCache extends ChangeNotifier {
  PhotoCache(this._api, {this.maxEntries = 80});

  final ApiClient _api;
  final int maxEntries;

  final LinkedHashMap<String, Uint8List> _memory = LinkedHashMap();
  final Map<String, Future<Uint8List?>> _inFlight = {};
  Directory? _diskDir;
  bool _diskUnavailable = false;
  int _generation = 0;

  /// Returns cached image bytes immediately if present in memory.
  Uint8List? cached(String? photoUrl) {
    if (photoUrl == null || photoUrl.isEmpty) return null;
    final bytes = _memory.remove(photoUrl);
    if (bytes != null) {
      _memory[photoUrl] = bytes;
    }
    return bytes;
  }

  /// Stores uploaded photo bytes immediately so UI updates without refetching.
  void put(String photoUrl, Uint8List bytes) {
    if (photoUrl.isEmpty || bytes.isEmpty) return;
    _storeMemory(photoUrl, bytes);
    _writeDisk(photoUrl, bytes);
    notifyListeners();
  }

  /// Loads photo bytes from memory, disk cache, or the authenticated API.
  Future<Uint8List?> fetch(String? photoUrl) {
    if (photoUrl == null || photoUrl.isEmpty) return Future.value(null);
    final mem = cached(photoUrl);
    if (mem != null) return Future.value(mem);
    final existing = _inFlight[photoUrl];
    if (existing != null) return existing;

    final gen = _generation;
    final future = _load(photoUrl, gen);
    _inFlight[photoUrl] = future;
    future.whenComplete(() {
      if (_inFlight[photoUrl] == future) {
        _inFlight.remove(photoUrl);
      }
    });
    return future;
  }

  /// Removes a single cached [photoUrl] from memory and disk.
  void evictUrl(String? photoUrl) {
    if (photoUrl == null || photoUrl.isEmpty) return;
    final removed = _memory.remove(photoUrl) != null;
    _evictSingleDisk(photoUrl);
    if (removed) {
      notifyListeners();
    }
  }

  /// Clears cached entries associated with [personId].
  void evictPerson(String personId) {
    final prefix = '/api/people/$personId/photo';
    final keys = [
      for (final key in _memory.keys)
        if (key.contains(prefix)) key,
    ];
    for (final k in keys) {
      _memory.remove(k);
    }
    _evictPersonDisk(prefix);
    if (keys.isNotEmpty) {
      notifyListeners();
    }
  }

  /// Drops all cached photos (for instance on sign-out or tree switch).
  void clear() {
    _generation++;
    _memory.clear();
    _inFlight.clear();
    notifyListeners();
  }

  Future<Uint8List?> _load(String photoUrl, int gen) async {
    if (photoUrl.startsWith('data:')) {
      try {
        final bytes = UriData.fromUri(Uri.parse(photoUrl)).contentAsBytes();
        if (gen != _generation || bytes.isEmpty) return null;
        _storeMemory(photoUrl, bytes);
        notifyListeners();
        return bytes;
      } on Exception {
        return null;
      }
    }
    final diskBytes = await _readDisk(photoUrl);
    if (gen != _generation) return null;
    if (diskBytes != null && diskBytes.isNotEmpty) {
      _storeMemory(photoUrl, diskBytes);
      notifyListeners();
      return diskBytes;
    }
    try {
      final bytes = await _api.getBytes(photoUrl);
      if (gen != _generation || bytes.isEmpty) return null;
      _storeMemory(photoUrl, bytes);
      await _writeDisk(photoUrl, bytes);
      notifyListeners();
      return bytes;
    } on Exception {
      return null;
    }
  }

  void _storeMemory(String key, Uint8List bytes) {
    _memory.remove(key);
    _memory[key] = bytes;
    while (_memory.length > maxEntries) {
      _memory.remove(_memory.keys.first);
    }
  }

  Future<Directory?> _ensureDiskDir() async {
    if (kIsWeb || _diskUnavailable) return null;
    if (_diskDir != null) return _diskDir;
    try {
      final temp = await getTemporaryDirectory();
      final dir = Directory('${temp.path}${Platform.pathSeparator}member_photos');
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      _diskDir = dir;
      return dir;
    } on Exception {
      _diskUnavailable = true;
      return null;
    }
  }

  String _diskFileName(String photoUrl) =>
      base64Url.encode(utf8.encode(photoUrl)).replaceAll('=', '_');

  Future<Uint8List?> _readDisk(String photoUrl) async {
    final dir = await _ensureDiskDir();
    if (dir == null) return null;
    try {
      final file = File(
        '${dir.path}${Platform.pathSeparator}${_diskFileName(photoUrl)}',
      );
      if (!await file.exists()) return null;
      final bytes = await file.readAsBytes();
      return bytes.isEmpty ? null : bytes;
    } on Exception {
      return null;
    }
  }

  Future<void> _writeDisk(String photoUrl, Uint8List bytes) async {
    final dir = await _ensureDiskDir();
    if (dir == null) return;
    try {
      final file = File(
        '${dir.path}${Platform.pathSeparator}${_diskFileName(photoUrl)}',
      );
      await file.writeAsBytes(bytes, flush: false);
    } on Exception {
      // Cache persistence is best-effort.
    }
  }

  Future<void> _evictSingleDisk(String photoUrl) async {
    final dir = await _ensureDiskDir();
    if (dir == null) return;
    try {
      final file = File(
        '${dir.path}${Platform.pathSeparator}${_diskFileName(photoUrl)}',
      );
      if (await file.exists()) {
        await file.delete();
      }
    } on Exception {
      // Cache eviction is best-effort.
    }
  }

  Future<void> _evictPersonDisk(String prefix) async {
    final dir = await _ensureDiskDir();
    if (dir == null) return;
    try {
      await for (final entity in dir.list()) {
        if (entity is! File) continue;
        final name = entity.uri.pathSegments.last.replaceAll('_', '=');
        try {
          final decoded = utf8.decode(base64Url.decode(name));
          if (decoded.contains(prefix)) {
            await entity.delete();
          }
        } on FormatException {
          // Ignore unrelated files in the cache directory.
        }
      }
    } on Exception {
      // Cache eviction is best-effort.
    }
  }
}
