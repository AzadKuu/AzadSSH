import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:azad_ssh/foundation/app_theme.dart';
import 'package:azad_ssh/foundation/appdata.dart';
import 'package:azad_ssh/pages/main_page.dart';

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
    WidgetsFlutterBinding.ensureInitialized();
    final support = await getApplicationSupportDirectory();
    dataPath = support.path;
    await Appdata.instance.init();
  }
}

void main() async {
  await App.init();
  runApp(const AzadSshApp());
}

class AzadSshApp extends StatelessWidget {
  const AzadSshApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AzadSSH',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: Appdata.instance.themeMode,
      localizationsDelegates: const [
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: const [
        Locale('zh', 'CN'),
        Locale('en', 'US'),
      ],
      home: const MainPage(),
    );
  }
}
