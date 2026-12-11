import 'dart:convert';
import 'dart:io';

import 'disha_storage.dart';

class _FileDishaStorage implements DishaStorage {
  _FileDishaStorage()
      : _file = File('${Directory.systemTemp.path}/disha_storage_v1.json');

  final File _file;

  Map<String, String> _readMap() {
    try {
      if (!_file.existsSync()) return <String, String>{};
      final raw = jsonDecode(_file.readAsStringSync());
      if (raw is Map) {
        return raw.map((k, v) => MapEntry('$k', '$v'));
      }
    } catch (_) {}
    return <String, String>{};
  }

  void _writeMap(Map<String, String> data) {
    try {
      _file.writeAsStringSync(jsonEncode(data), flush: true);
    } catch (_) {}
  }

  @override
  String? read(String key) => _readMap()[key];

  @override
  void write(String key, String value) {
    final map = _readMap();
    map[key] = value;
    _writeMap(map);
  }

  @override
  void remove(String key) {
    final map = _readMap();
    map.remove(key);
    _writeMap(map);
  }
}

DishaStorage createPlatformDishaStorage() => _FileDishaStorage();
