# AzadSSH

跨平台 SSH 工具：**终端 / SFTP / 端口转发 / WebDAV 同步 / AI 协同**。

支持 **HarmonyOS PC** 与 **Windows PC**（Flutter 一份代码 + 鸿蒙 ArkTS 桥接）。

> 技术栈：Flutter（业务逻辑一份代码）+ ArkTS channel（鸿蒙原生能力桥接），整体架构沿用 [venera](https://github.com/venera-app/venera) 的跨平台 + 鸿蒙适配方案。

---

## 功能规划

| 能力 | 说明 | 阶段 |
|---|---|---|
| 连接管理 | 多主机 CRUD、密码 / 密钥 / Agent 认证 | P1 |
| 交互式终端 | PTY + 终端模拟、配色、滚动、复制粘贴 | P2 |
| SFTP 文件传输 | 文件管理器、上传 / 下载 / 重命名 / 权限 | P3 |
| 端口转发 / 隧道 | 本地 / 远程映射、SOCKS 代理 | P4 |
| WebDAV 同步 | 连接配置、命令片段跨设备同步（密钥脱敏） | P5 |
| AI 协同 | 端侧 AI 优先（鸿蒙 @hms.ai）+ 云端增强、安全闸门、Agent 执行 | P6 |

> 详细规划见 [PLAN.md](PLAN.md)。

## 环境要求

- **Windows 10/11**（开发机）
- [Git](https://git-scm.com/download/win)
- **HarmonyOS SDK 6.1+**（构建鸿蒙 HAP 时需要，需安装 [DevEco Studio](https://developer.huawei.com/consumer/cn/deveco-studio/)）
- 鸿蒙真机 / 模拟器（跑鸿蒙端时需要）

## 下载 Flutter（鸿蒙适配版）

> ⚠️ **必须使用 ohos-flutter（鸿蒙适配版），不要用普通 Flutter**。
> 普通 Flutter 无法生成 / 构建鸿蒙（ohos）平台。
>
> ⚠️ **不要下载 zip 压缩包 release**：zip 解压后没有 `.git` 目录，flutter 工具会报
> `The Flutter directory is not a clone of the GitHub project` 拒绝运行；且 zip 里的
> `version` / `bin/cache` 信息不完整，还会触发 `Flutter SDK version is 0.0.0-unknown` 导致依赖无法解析。
> **请严格用 git clone 方式获取**。

### 操作步骤

```powershell
# 1. 克隆鸿蒙适配版 Flutter（源码方式，含完整 git 历史）
#    建议放在固定目录，例如 D:\workspace\flutter\ohos-flutter
git clone -b oh-3.41.9-release --depth 1 https://gitcode.com/openharmony-sig/flutter_flutter.git D:\workspace\flutter\ohos-flutter

# 2. 验证（首次运行会自动下载 Dart SDK 到 bin/cache，可能耗时几分钟）
D:\workspace\flutter\ohos-flutter\bin\flutter.bat --version
```

**验证成功的标志**：输出类似下方，且 **`Flutter 3.41.x` 版本号必须出现**（不能是空白）：

```text
Flutter 3.41.10-ohos-1.0.0 • channel [user-branch] • ...
Framework • revision xxx
Tools • Dart 3.11.5 • DevTools 2.54.1
```

如果版本号处是空白、或运行报 `0.0.0-unknown`，说明下载方式不对，回到第 1 步用 git clone。

### 常用分支

| 分支 | 说明 |
| --- | --- |
| `oh-3.41.9-release` | 3.41.9 稳定版（经验证可用） |
| `master` / 更新分支 | 可看仓库实际 tag 选择 |

### 注意事项

- 本机若装了多个 Flutter，执行命令时**统一用完整路径** `D:\workspace\flutter\ohos-flutter\bin\flutter.bat`，避免 PATH 里混用导致版本错乱。
- 不要修改 SDK 根目录的 `version` 文件（被还原过），版本问题一律回到 git clone 解决。

## 构建运行

```powershell
cd D:\workspace\AzadSSH
$flutter = "D:\workspace\flutter\ohos-flutter\bin\flutter.bat"

# 拉取依赖（首次）
& $flutter pub get

# 跑 Windows 桌面端
& $flutter run -d windows

# 查看可用设备 / 模拟器
& $flutter devices

# 跑鸿蒙端（需 DevEco 模拟器或连接真机）
& $flutter run -d ohos

# 构建 Windows 发布包
& $flutter build windows

# 构建鸿蒙 HAP（产物在 ohos/entry/build/default/outputs/）
& $flutter build hap
```

## 项目结构

```
AzadSSH/
├─ lib/
│  ├─ main.dart              # 入口（App 单例 + 平台判断 + 主题）
│  ├─ foundation/            # 核心逻辑
│  │  ├─ app.dart            # 平台判断（isOhos / isWindows）
│  │  ├─ appdata.dart        # 配置持久化
│  │  ├─ app_theme.dart      # 种子配色 + 深色模式（flex_seed_scheme）
│  │  ├─ consts.dart         # 常量 + AI 安全闸门
│  │  ├─ ssh/  terminal/  sftp/  tunnel/  ai/  sync/   # 各功能模块（按阶段开发）
│  ├─ pages/                 # UI（连接 / 终端 / 文件 / 隧道 / 片段 / 设置）
│  ├─ components/  utils/
├─ ohos/                     # 鸿蒙工程（ArkTS channel：PTY、端侧 AI）
├─ windows/                  # Windows 工程
├─ assets/                   # 资源（中英文案等）
├─ PLAN.md                   # 开发规划
└─ pubspec.yaml
```

## 构建环境常见问题

| 问题 | 原因 | 解决 |
| --- | --- | --- |
| `The current Flutter SDK version is 0.0.0-unknown` | SDK 版本缺失（zip 解压 / version 文件损坏） | 用 git clone 重新获取，见「下载 Flutter」 |
| `The Flutter directory is not a clone of the GitHub project` | 非 git clone 获取 | 同上 |
| `xterm ^4.1.0 ... doesn't match any versions` | 包版本约束过时 | 用 `flutter pub add xterm dartssh2` 自动解析 |
| `intl` 版本冲突 | flutter_localizations 固定 intl 版本 | pubspec 使用 `intl: ^0.20.2` |

## License

GPL-3.0