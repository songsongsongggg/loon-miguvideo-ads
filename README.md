# 咪咕视频 Loon 去广告插件

当前目录提供一个可直接导入 Loon 的插件：

```text
MiguVideoAds.plugin
```

插件只做网络层广告与统计域名拦截，不使用 MITM，不改响应体，不绕过会员、版权、DRM 或付费播放权益。

## 使用方式

把 `MiguVideoAds.plugin` 放到可访问的 raw URL 后，在 Loon 里添加插件订阅。

本地调试时也可以先复制插件内容到 Loon 的本地插件入口；最终长期使用建议放到自己的 GitHub/Gist/静态文件服务，方便后续更新。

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
