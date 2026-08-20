import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

import 'package:azad_ssh/foundation/app.dart';

/// 应用配置持久化。
///
/// 复用 venera 的 Appdata 单例 + JSON 模式，P0 阶段仅持久化主题模式与基础设置。
/// 后续阶段扩展：连接列表、命令片段、AI 配置、WebDAV 配置等。
class Appdata {
  Appdata._create();
  static final Appdata instance = Appdata._create();

  ThemeMode themeMode = ThemeMode.dark;
  String locale = 'zh_CN';

  Map<String, dynamic> _data = {};
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    await load();
    _initialized = true;
  }

  Future<void> load() async {
    try {
      final file = File(p.join(App.dataPath, 'appdata.json'));
      if (await file.exists()) {
        _data = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
        themeMode = _parseThemeMode(_data['themeMode'] as String?);
        locale = _data['locale'] as String? ?? 'zh_CN';
      }
    } catch (e) {
      _data = {};
    }
  }

  Future<void> save() async {
    _data['themeMode'] = themeMode.name;
    _data['locale'] = locale;
    final file = File(p.join(App.dataPath, 'appdata.json'));
    await file.writeAsString(jsonEncode(_data));
  }

  ThemeMode _parseThemeMode(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.dark;
    }
  }
}
