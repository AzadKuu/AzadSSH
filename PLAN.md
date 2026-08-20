# AzadSSH 开发规划

跨平台 SSH 工具：终端 / SFTP / 端口转发 / WebDAV 同步 / AI 协同。
支持 **HarmonyOS PC** 与 **Windows PC**，技术栈 Flutter 跨平台 + 鸿蒙 ArkTS 桥接（复用 venera 架构）。

## 技术栈

| 层 | 选型 |
|---|---|
| 业务逻辑 | Flutter / Dart（一份代码跑 Windows / 鸿蒙 / 移动端） |
| 鸿蒙原生 | ArkTS channel（PTY、端侧 AI、.so 加载） |
| SSH/SFTP | `dartssh2`（纯 Dart，跨平台无原生障碍） |
| 终端模拟 | `xterm` |
| PTY | Windows: ConPTY；鸿蒙: ArkTS channel 自实现 |
| WebDAV | `webdav_client`（复用 venera） |
| 存储 | `sqlite3`（后续阶段，鸿蒙需 .so 适配） |
| AI | 端侧优先（鸿蒙 `@hms.ai`），云端增强（用户自配 key） |
| 主题 | `flex_seed_scheme` + 深色模式 |

## 目录结构

```
AzadSSH/
├─ lib/
│  ├─ main.dart                 # 入口
│  ├─ foundation/               # 核心
│  │  ├─ app.dart               # App 单例 + 平台判断
│  │  ├─ app_theme.dart         # 种子配色 + 深色模式
│  │  ├─ appdata.dart           # 配置持久化
│  │  ├─ consts.dart            # 常量 + 安全闸门正则
│  │  ├─ ohos_compat.dart       # 鸿蒙 FFI/降级（后续）
│  │  ├─ ssh/                   # dartssh2 封装（P1）
│  │  ├─ terminal/              # xterm + PTY（P2）
│  │  ├─ sftp/                  # SFTP 操作（P3）
│  │  ├─ tunnel/                # 端口转发（P4）
│  │  ├─ ai/                    # AI Agent（P6）
│  │  └─ sync/                  # WebDAV 同步（P5）
│  ├─ pages/                    # UI
│  │  ├─ main_page.dart         # 主框架（侧边导航）
│  │  ├─ connections/           # 连接管理（P1）
│  │  ├─ terminal/              # 终端页（P2）
│  │  ├─ files/                 # SFTP 文件管理（P3）
│  │  ├─ tunnels/               # 隧道管理（P4）
│  │  ├─ snippets/              # 命令片段库（P1）
│  │  └─ settings/              # 设置
│  ├─ components/
│  └─ utils/
├─ ohos/                        # 鸿蒙工程（ArkTS channel）
│  └─ entry/src/main/ets/
│     ├─ entryability/EntryAbility.ets
│     ├─ pty/PtyBridge.ets      # 鸿蒙 PTY 桥接（P2）
│     └─ ai/AiBridge.ets        # @hms.ai 桥接（P6）
├─ windows/                     # Windows 工程
└─ pubspec.yaml
```

## 开发阶段

| 阶段 | 内容 | 状态 |
|---|---|---|
| **P0 脚手架** | Flutter 工程 + ohos/windows 平台 + App 骨架 + 深色主题 | 🔄 进行中 |
| **P1 连接管理 + SSH 核心** | dartssh2 封装、连接 CRUD、密钥管理、SQLite 持久化、命令片段库 | ⬜ |
| **P2 终端 UI** | xterm 集成、PTY 桥接（Windows ConPTY + 鸿蒙 channel）、配色/滚动/复制 | ⬜ |
| **P3 SFTP** | 文件管理器 UI、上传/下载/重命名/权限、拖拽 | ⬜ |
| **P4 端口转发** | 本地/远程转发、SOCKS 代理、隧道管理 UI | ⬜ |
| **P5 WebDAV 同步** | 复用 DataSync、字段级同步、冲突合并、密钥脱敏 | ⬜ |
| **P6 AI Agent** | 上下文采集、端侧/云端 LLM、安全闸门、确认执行、反馈循环 | ⬜ |
| **P7 鸿蒙增强** | 端侧 AI、深色打磨、视觉丰富、应用接续（可选） | ⬜ |

## AI Agent 设计

```
终端上下文采集 → LLM(端侧优先/云端增强) → 命令生成 → 安全闸门 → 用户确认 → 执行 → 反馈 → 循环
```

- **端侧优先**：鸿蒙先调 `@hms.ai`，能力不足或非鸿蒙则调云端 API
- **安全闸门**：危险命令正则拦截（见 `consts.dart`）→ 强制人工确认
- **确认粒度**：只读自动执行 / 写操作需确认 / 危险操作二次确认
- **反馈循环**：执行结果回灌 LLM 决定下一步

## WebDAV 同步

同步：连接配置（密钥脱敏）、命令片段、历史、UI 偏好。复用 venera `DataSync` 模式（`syncdata.json` + `disableSyncFields`）。密钥/密码默认不同步或加密同步。

## 构建命令

```powershell
# 用鸿蒙适配版 flutter（D:\workspace\flutter\ohos-flutter）
$flutter = "D:\workspace\flutter\ohos-flutter\bin\flutter.bat"

# 拉依赖
& $flutter pub get

# 跑 Windows
& $flutter run -d windows

# 跑鸿蒙（需模拟器/设备）
& $flutter run -d ohos

# 构建鸿蒙 HAP
& $flutter build hap
```
