import 'disha_storage_io.dart'
    if (dart.library.js_interop) 'disha_storage_web.dart' as platform;

/// Lightweight synchronous key-value storage abstraction with zero native
/// plugins (uses browser `localStorage` on web and local JSON on IO).
abstract interface class DishaStorage {
  String? read(String key);
  void write(String key, String value);
  void remove(String key);
}

class MemoryDishaStorage implements DishaStorage {
  final Map<String, String> _store = <String, String>{};

  @override
  String? read(String key) => _store[key];

  @override
  void write(String key, String value) => _store[key] = value;

  @override
  void remove(String key) => _store.remove(key);
}

DishaStorage createDefaultDishaStorage() =>
    platform.createPlatformDishaStorage();
