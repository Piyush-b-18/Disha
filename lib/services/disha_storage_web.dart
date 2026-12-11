import 'dart:js_interop';

import 'disha_storage.dart';

@JS('localStorage.getItem')
external JSString? _lsGetItem(JSString key);

@JS('localStorage.setItem')
external void _lsSetItem(JSString key, JSString value);

@JS('localStorage.removeItem')
external void _lsRemoveItem(JSString key);

class _WebLocalStorage implements DishaStorage {
  @override
  String? read(String key) {
    try {
      return _lsGetItem(key.toJS)?.toDart;
    } catch (_) {
      return null;
    }
  }

  @override
  void write(String key, String value) {
    try {
      _lsSetItem(key.toJS, value.toJS);
    } catch (_) {}
  }

  @override
  void remove(String key) {
    try {
      _lsRemoveItem(key.toJS);
    } catch (_) {}
  }
}

DishaStorage createPlatformDishaStorage() => _WebLocalStorage();
