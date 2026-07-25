import 'package:hive_flutter/hive_flutter.dart';

class LocalCacheService {
  static const String _appBoxName = 'instantdm_cache';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(_appBoxName);
  }

  Box get _box => Hive.box(_appBoxName);

  Future<void> set(String key, dynamic value) async {
    await _box.put(key, value);
  }

  dynamic get(String key, {dynamic defaultValue}) {
    return _box.get(key, defaultValue: defaultValue);
  }

  Future<void> remove(String key) async {
    await _box.delete(key);
  }

  Future<void> clear() async {
    await _box.clear();
  }
}
