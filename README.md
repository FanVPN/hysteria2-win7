# Hysteria 2 — Windows 7 兼容版

本仓库提供 [Hysteria 2](https://github.com/apernet/hysteria) 的 **Windows 7 / Windows Server 2008 R2（32 位）兼容编译版**。

官方发布的 Hysteria 2 二进制文件使用较新的 Go 工具链构建，自 Go 1.21 起已放弃对 Windows 7 的支持，因此在 Win7 上运行会报 `not a valid Win32 application` 或缺少系统 DLL 等错误。本仓库使用 [go-legacy-win7](https://github.com/thongtech/go-legacy-win7) 工具链重新编译，恢复了对 Win7 的支持。

> ⚠️ 本仓库为**非官方**第三方编译版本，与 Hysteria 官方（Aperture Internet Laboratory）无关。源代码、协议、功能均来自上游项目，本仓库仅改变了编译工具链以兼容旧系统。

---

## 适用系统

| 系统 | 架构 | 支持 |
|------|------|------|
| Windows 7 RTM / SP1 | x86 (32 位) | ✅ |
| Windows Server 2008 R2 | x86 | ✅ |
| Windows 8 / 8.1 / 10 / 11 | x86 | ✅（向上兼容） |
| 64 位 Windows | x64 | ✅（32 位程序可在 64 位系统运行） |

---

## 下载

前往 [Releases](../../releases) 页面下载最新版本的 `hysteria-win7-x86.exe`。

---

## 使用方法

用法与官方 Hysteria 2 完全一致，请参考官方文档：

- 官方文档：<https://v2.hysteria.network/>
- 中文文档：<https://v2.hysteria.network/zh/>

基本命令示例：

\`\`\`cmd
:: 客户端模式
hysteria-win7-x86.exe client -c config.yaml

:: 查看版本
hysteria-win7-x86.exe version
\`\`\`

---

## 上游版本对应

每个 Release 的说明中会注明对应的上游 tag / commit，方便核对。

| 本仓库版本 | 对应 Hysteria 上游版本 | 编译工具链 |
|------------|------------------------|------------|
| （见 Releases） | app/v2.x.x | go-legacy-win7 |

---

## 自行编译

本版本可完全复现，编译脚本见仓库内 [\`build-win7.sh\`](build-win7.sh)。简要步骤：

1. 在 Linux 上安装 [go-legacy-win7](https://github.com/thongtech/go-legacy-win7) 工具链
2. 克隆官方 [apernet/hysteria](https://github.com/apernet/hysteria)
3. 设置 \`GOOS=windows GOARCH=386 CGO_ENABLED=0\` 交叉编译

详细命令见编译脚本。

---

## 许可证

本项目遵循上游 Hysteria 的 **MIT 许可证**，完整许可证见 [LICENSE](LICENSE)。

\`\`\`
Copyright (c) 2023 Aperture Internet Laboratory
\`\`\`

本仓库未修改任何源代码，仅提供使用不同工具链编译的二进制文件。所有版权归原作者所有。

---

## 致谢

- [apernet/hysteria](https://github.com/apernet/hysteria) — 原项目
- [thongtech/go-legacy-win7](https://github.com/thongtech/go-legacy-win7) — Win7 兼容 Go 工具链
