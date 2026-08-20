import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'package:azad_ssh/foundation/appdata.dart';

/// 应用全局单例与平台判断。
///
/// 复用 venera 的 App 模式：集中管理平台判断、数据路径、初始化流程。
class App {
  App._create();
  static final App instance = App._create();

  /// 数据目录（配置、数据库等）。
  static late String dataPath;

  /// 是否为鸿蒙平台。
  static bool get isOhos => Platform.operatingSystem == 'ohos';

  /// 是否为 Windows。
  static bool get isWindows => Platform.isWindows;

  /// 是否为桌面端（Windows / macOS / Linux / 鸿蒙 PC）。
  static bool get isDesktop =>
      isWindows || Platform.isMacOS || Platform.isLinux || isOhos;

  /// 是否为移动端。
  static bool get isMobile => Platform.isAndroid || Platform.isIOS;

  /// 应用初始化。在 runApp 之前调用。
  static Future<void> init() async {
    print('[azad_ssh] App.init() enter, isOhos=$isOhos, isWindows=$isWindows');
    try {
      final support = await getApplicationSupportDirectory();
      dataPath = support.path;
      // 鸿蒙上不保证数据目录自动创建，需显式建（否则写文件失败）。
      Directory(dataPath).createSync(recursive: true);
      print('[azad_ssh] dataPath=$dataPath');
      await Appdata.instance.init();
      print('[azad_ssh] Appdata initialized');
    } catch (e, s) {
      print('[azad_ssh] App.init() FAILED: $e\n$s');
    }
  }
}