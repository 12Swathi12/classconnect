/// Abstract interface for offline-first local state persistence.
abstract class LocalStorageService {
  /// Reads a stored JSON string for [key], or null if not present.
  Future<String?> readString(String key);

  /// Persists a JSON string [value] for [key].
  Future<void> writeString(String key, String value);

  /// Clears stored data for [key].
  Future<void> remove(String key);
}

/// In-memory fallback implementation of [LocalStorageService].
class InMemoryLocalStorageService implements LocalStorageService {
  final Map<String, String> _store = <String, String>{};

  @override
  Future<String?> readString(String key) async => _store[key];

  @override
  Future<void> writeString(String key, String value) async {
    _store[key] = value;
  }

  @override
  Future<void> remove(String key) async {
    _store.remove(key);
  }
}
