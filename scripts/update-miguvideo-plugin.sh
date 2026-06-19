#!/usr/bin/env sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
PLUGIN_FILE="$ROOT_DIR/MiguVideoAds.plugin"
MODULE_FILE="$ROOT_DIR/MiguVideoAds.module"
SOURCE_URL="${ANTI_AD_SURGE_URL:-https://raw.githubusercontent.com/privacy-protection-tools/anti-AD/master/anti-ad-surge.txt}"
MODE="${1:-}"

TMP_FILE=$(mktemp)
RULE_FILE=$(mktemp)
trap 'rm -f "$TMP_FILE" "$RULE_FILE"' EXIT

curl -fsSL "$SOURCE_URL" > "$TMP_FILE"

# 只提取咪咕视频相关域名；避免把 sadbmetrics.congresomigueldelibes.es 这种误含 migu 的无关域名带进规则。
awk -F, '
$1 == "DOMAIN-SUFFIX" {
    domain = $2
    if (domain ~ /(^|\.)miguvideo\.com$/ || domain ~ /(^|[.-])xzomigu\.cc$/) {
        if (domain != "v.miguvideo.com") {
            print "DOMAIN-SUFFIX," domain ",REJECT"
        }
    }
}
' "$TMP_FILE" | sort -u > "$RULE_FILE"

if [ "$MODE" = "--strict" ]; then
    if grep -q '^DOMAIN-SUFFIX,v\.miguvideo\.com$' "$TMP_FILE"; then
        printf '%s\n' "DOMAIN-SUFFIX,v.miguvideo.com,REJECT" >> "$RULE_FILE"
    fi
fi

sort -u "$RULE_FILE" -o "$RULE_FILE"
NOW=$(TZ=Asia/Shanghai date '+%Y-%m-%d %H:%M:%S')

write_rules_file() {
    out_file="$1"

    printf '%s\n' '#!name=咪咕视频去广告'
    printf '%s\n' '#!desc=网络层拦截咪咕视频广告与统计域名；不处理会员、版权、DRM 或付费内容。'
    printf '%s\n' '#!author=Codex'
    printf '%s\n' '#!homepage=https://github.com/songsongsongggg/loon-miguvideo-ads'
    printf '%s\n' "#!date = $NOW"
    printf '\n%s\n' '[Rule]'
    printf '%s\n' '# 来源：anti-AD。仅保留咪咕视频相关域名，剔除无关的 congresomigueldelibes.es。'
    cat "$RULE_FILE"

    if [ "$MODE" != "--strict" ]; then
        printf '\n%s\n' '# anti-AD 当前也包含 v.miguvideo.com。这个域名过于泛化，可能影响播放页、分享页或视频接口，默认不启用。'
        printf '%s\n' '# 如确认它只承担广告流量，再执行 ./scripts/update-miguvideo-plugin.sh --strict。'
        printf '%s\n' '# DOMAIN-SUFFIX,v.miguvideo.com,REJECT'
    fi
}

write_rules_file "$PLUGIN_FILE" > "$PLUGIN_FILE"
write_rules_file "$MODULE_FILE" > "$MODULE_FILE"

printf '已更新 %s\n' "$PLUGIN_FILE"
printf '已更新 %s\n' "$MODULE_FILE"
