# 咪咕视频 Loon 去广告插件

这个仓库提供一个可直接导入 Loon 的插件：

```text
MiguVideoAds.plugin
```

插件只做网络层广告与统计域名拦截，不使用 MITM，不改响应体，不绕过会员、版权、DRM 或付费播放权益。

## 使用方式

在 Loon 里添加插件订阅 URL：

```text
https://raw.githubusercontent.com/songsongsongggg/loon-miguvideo-ads/main/MiguVideoAds.plugin
```

路径：

```text
配置 -> 插件 -> + -> 添加插件 URL
```

粘贴上面的 URL 后保存并启用。这个插件不需要开启 MITM，也不需要安装证书。

## 维护方式

定期执行：

```sh
./scripts/update-miguvideo-plugin.sh
```

脚本会从 anti-AD 的 Surge 格式规则源提取 `miguvideo.com` 与 `xzomigu.cc` 相关规则，重新生成 `MiguVideoAds.plugin`。默认会跳过 `v.miguvideo.com`，因为该域名粒度太粗，可能影响正常播放或分享链路。

确认 `v.miguvideo.com` 在你的抓包环境里只承担广告流量后，可以执行：

```sh
./scripts/update-miguvideo-plugin.sh --strict
```

## 规则来源

- Loon 插件格式参考：`Loon0x00/LoonExampleConfig`
- 规则来源：`privacy-protection-tools/anti-AD`

维护时优先跟随公开规则源；如果咪咕视频 App 改版后仍有广告，需要重新抓包补充具体广告域名，避免用过宽规则误伤播放。
