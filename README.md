# CMBTweak · 招行本地余额

越狱插件（MobileSubstrate dylib）。打开招行 App 时，
把「我的」页上显示为金额的文字替换成本机设置的数字。只改显示，不联网。

## 装法

1. 越狱机（Dopamine / palera1n 等 rootless 环境）
2. 用 Filza 或 Sileo 装 `CMBTweak_1.0.0_rootless.deb`
3. 重启 SpringBoard

## 配置

用 Filza 编辑：

```
/var/mobile/Library/Preferences/com.yehuang.cmbtweak.plist
```

```xml
<dict>
    <key>balance</key>
    <string>888888.88</string>
</dict>
```

改完杀进程重开招行 App 生效。

## 云编译

仓库里的 `build-workflow.yml` 需要移动到 `.github/workflows/build.yml`（GitHub 网页 Add file → 输入路径 `.github/workflows/build.yml`），
之后每次 push 都会自动在 macOS runner 上编译并产出 `CMBTweak_1.0.0_rootless.deb`（Actions → Artifacts 下载）。
