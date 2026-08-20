/// 全局常量。
class Consts {
  Consts._();

  static const String appName = 'AzadSSH';
  static const String appVersion = '0.1.0';

  /// 终端默认配色（ANSI 16 色）。
  static const String defaultTerminalFontFamily = 'monospace';

  /// AI Agent 安全闸门：危险命令正则（命中需强制人工确认）。
  static const List<String> dangerousCommandPatterns = [
    r'rm\s+-rf\s+/',
    r'rm\s+-rf\s+~',
    r'mkfs\.',
    r'dd\s+if=.*of=/dev/sd',
    r':\(\)\s*\{\s*:\|:&\s*\};\s*:', // fork bomb
    r'chmod\s+-R\s+777\s+/',
    r'>\s*/dev/sd[a-z]',
    r'shutdown',
    r'reboot',
    r'init\s+0',
  ];

  /// 默认 SSH 端口。
  static const int defaultSshPort = 22;
}
