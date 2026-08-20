import 'dart:io';

import 'package:flutter/material.dart';

import 'package:azad_ssh/foundation/app.dart';
import 'package:azad_ssh/foundation/appdata.dart';
import 'package:azad_ssh/foundation/consts.dart';

/// 主页面：桌面端左侧 NavigationRail + 内容区，移动端底部导航。
///
/// 6 个目的地：连接 / 终端 / 文件 / 隧道 / 片段 / 设置。
/// P0 阶段为占位内容，后续阶段逐步替换为真实页面。
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  static const List<NavigationDestination> destinations = [
    NavigationDestination(
      icon: Icon(Icons.dns_outlined),
      selectedIcon: Icon(Icons.dns),
      label: '连接',
    ),
    NavigationDestination(
      icon: Icon(Icons.terminal_outlined),
      selectedIcon: Icon(Icons.terminal),
      label: '终端',
    ),
    NavigationDestination(
      icon: Icon(Icons.folder_outlined),
      selectedIcon: Icon(Icons.folder),
      label: '文件',
    ),
    NavigationDestination(
      icon: Icon(Icons.alt_route_outlined),
      selectedIcon: Icon(Icons.alt_route),
      label: '隧道',
    ),
    NavigationDestination(
      icon: Icon(Icons.code_outlined),
      selectedIcon: Icon(Icons.code),
      label: '片段',
    ),
    NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: '设置',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (App.isDesktop) {
      return _buildDesktop(context);
    }
    return _buildMobile(context);
  }

  Widget _buildDesktop(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: scheme.outlineVariant.withValues(alpha: 0.5),
                ),
              ),
            ),
            child: NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: (i) => setState(() => selectedIndex = i),
              labelType: NavigationRailLabelType.all,
              leading: _buildAppLogo(context),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dns_outlined),
                  selectedIcon: Icon(Icons.dns),
                  label: Text('连接'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.terminal_outlined),
                  selectedIcon: Icon(Icons.terminal),
                  label: Text('终端'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.folder_outlined),
                  selectedIcon: Icon(Icons.folder),
                  label: Text('文件'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.alt_route_outlined),
                  selectedIcon: Icon(Icons.alt_route),
                  label: Text('隧道'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.code_outlined),
                  selectedIcon: Icon(Icons.code),
                  label: Text('片段'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: Text('设置'),
                ),
              ],
            ),
          ),
          Expanded(child: _buildContent(context)),
        ],
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    return Scaffold(
      body: _buildContent(context),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (i) => setState(() => selectedIndex = i),
        destinations: destinations,
      ),
    );
  }

  Widget _buildAppLogo(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [scheme.primary, scheme.tertiary],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.terminal, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return const _PlaceholderPage(
          icon: Icons.dns,
          title: '连接管理',
          hint: '在此新建 SSH 连接（主机 / 端口 / 用户 / 密钥）',
          phase: 'P1',
        );
      case 1:
        return const _PlaceholderPage(
          icon: Icons.terminal,
          title: '终端',
          hint: '选择一个连接后打开交互式终端',
          phase: 'P2',
        );
      case 2:
        return const _PlaceholderPage(
          icon: Icons.folder,
          title: '文件传输',
          hint: 'SFTP 文件管理：浏览 / 上传 / 下载 / 权限',
          phase: 'P3',
        );
      case 3:
        return const _PlaceholderPage(
          icon: Icons.alt_route,
          title: '端口转发',
          hint: '本地 / 远程端口映射与 SOCKS 代理',
          phase: 'P4',
        );
      case 4:
        return const _PlaceholderPage(
          icon: Icons.code,
          title: '命令片段',
          hint: '预设常用命令片段，一键执行',
          phase: 'P1',
        );
      case 5:
        return const _SettingsPage();
      default:
        return const SizedBox.shrink();
    }
  }
}

/// 占位页面：展示功能图标、标题、所属阶段。
class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({
    required this.icon,
    required this.title,
    required this.hint,
    required this.phase,
  });

  final IconData icon;
  final String title;
  final String hint;
  final String phase;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    scheme.primary.withValues(alpha: 0.8),
                    scheme.tertiary.withValues(alpha: 0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(icon, size: 48, color: Colors.white),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              hint,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: scheme.secondaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '阶段 $phase',
                style: TextStyle(
                  color: scheme.onSecondaryContainer,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 设置页：主题切换（P0 唯一真实功能）。
class _SettingsPage extends StatefulWidget {
  const _SettingsPage();

  @override
  State<_SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<_SettingsPage> {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final appdata = Appdata.instance;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text('设置', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('外观', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 16),
                for (final mode in ThemeMode.values)
                  RadioListTile<ThemeMode>(
                    value: mode,
                    groupValue: appdata.themeMode,
                    title: Text(_themeModeLabel(mode)),
                    onChanged: (v) async {
                      if (v == null) return;
                      appdata.themeMode = v;
                      await appdata.save();
                      setState(() {});
                    },
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('关于', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                _infoRow(context, '应用', Consts.appName),
                _infoRow(context, '版本', Consts.appVersion),
                _infoRow(
                  context,
                  '平台',
                  App.isOhos
                      ? 'HarmonyOS'
                      : App.isWindows
                          ? 'Windows'
                          : Platform.operatingSystem,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _infoRow(BuildContext context, String label, String value) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: scheme.onSurfaceVariant)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  String _themeModeLabel(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return '深色';
      case ThemeMode.light:
        return '浅色';
      case ThemeMode.system:
        return '跟随系统';
    }
  }
}
