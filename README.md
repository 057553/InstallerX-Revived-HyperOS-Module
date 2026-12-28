# InstallX Revived For HyperOS

将 InstallerX Revived 通过模块形式替换为小米 HyperOS 系统安装器，避免 123 云盘等应用调用官方默认安装器。模块核心逻辑为替换 `com.miui.packageinstaller`，并修复 NoMount 下同名替换的 readdir 双条目问题。

项目基于 [ByteJuno/InstallerX-Revived-AOSP-Module](https://github.com/ByteJuno/InstallerX-Revived-AOSP-Module) 二改。模块 id `InstallX_HyperOS`，作者 Nerder。

## 安装

1. 卸载其他安装器模块后，刷入模块 zip 并重启。
2. 已安装本模块的设备支持在 KernelSU 等管理器中通过 `update.json` 在线检测并更新。

核验：

```sh
ls -lai /product/priv-app/MIUIPackageInstaller/   # 仅 InstallerX.apk
pm path com.miui.packageinstaller
dumpsys package com.miui.packageinstaller | grep -i LauncherAlias
```

## 构建

- **GitHub Actions**：每周一自动检查上游新版本，有更新时自动构建并发布；也可手动触发（支持指定 `ref` 与 `force`）。
- **本地**：执行 `./build_run.sh`，产物为 `dist/InstallerX-Revived-HyperOS-<TAG>.zip`（需 JDK 25、Android SDK 及 bash/perl/zip，脚本读取 `JAVA_HOME`、`ANDROID_HOME` 与 `SIGNING_*` 环境变量）。

Actions secrets：

| Secret | 说明 |
|---|---|
| `SIGNING_KEY_STORE_BASE64` | 签名密钥库 `module.jks` 的 Base64 内容 |
| `SIGNING_STORE_PASSWORD` | 密钥库密码 |
| `SIGNING_KEY_ALIAS` | 密钥别名（`installerx`） |
| `SIGNING_KEY_PASSWORD` | 密钥密码（与密钥库密码相同） |
| `GH_PACKAGES_TOKEN` | classic PAT，仅需 `read:packages`；仅在 miuix 依赖未预打包时用于从 GitHub Packages 拉取 |

## 已知限制

- 签名密钥 `module.jks` 丢失后无法恢复，届时需重新生成并同步更新 CI secrets。

## 感谢名单

- **项目核心**：[wxxsfxyzm/InstallerX-Revived](https://github.com/wxxsfxyzm/InstallerX-Revived) —— 安装器本体
- **原模块作者**：[ByteJuno/InstallerX-Revived-AOSP-Module](https://github.com/ByteJuno/InstallerX-Revived-AOSP-Module) —— 本项目基于该仓库二改
- **安装器模块、NoMount 挂载思路参考**：酷安 [@桜_y](https://www.coolapk.com/u/26454011)、[@Deepline](https://www.coolapk.com/u/22552086)

## 开源协议

[GPL-3.0](LICENSE)
