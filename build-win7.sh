#!/bin/bash
#
# build-win7.sh — 编译 Hysteria 2 的 Windows 7 (x86/32位) 兼容版
#
# 依赖：
#   - Linux 编译环境
#   - go-legacy-win7 工具链 (https://github.com/thongtech/go-legacy-win7)
#   - git
#
# 用法：
#   ./build-win7.sh [hysteria_tag]
#   例如：./build-win7.sh app/v2.7.0
#   不指定 tag 则编译 master 最新代码。
#
set -e

# ============ 配置 ============
# go-legacy-win7 安装路径（按实际情况修改）
GO_LEGACY_ROOT="/usr/local/go-legacy-win7"

# 上游仓库
HYSTERIA_REPO="https://github.com/apernet/hysteria.git"

# 输出文件名
OUTPUT="hysteria-win7-x86.exe"

# 要编译的 tag（可由命令行参数覆盖）
HYSTERIA_TAG="${1:-}"
# ==============================

echo "==> 设置 go-legacy-win7 工具链"
export GOROOT="$GO_LEGACY_ROOT"
export PATH="$GOROOT/bin:$PATH"

echo "==> Go 版本："
go version

echo "==> 克隆 Hysteria 源码"
if [ ! -d hysteria ]; then
    git clone "$HYSTERIA_REPO"
fi
cd hysteria

if [ -n "$HYSTERIA_TAG" ]; then
    echo "==> 切换到 tag: $HYSTERIA_TAG"
    git fetch --tags
    git checkout "$HYSTERIA_TAG"
else
    echo "==> 使用 master 最新代码"
    git pull
fi

echo "==> 记录编译版本"
git describe --tags --always > ../BUILD_VERSION.txt 2>/dev/null || git rev-parse HEAD > ../BUILD_VERSION.txt
echo "    版本: $(cat ../BUILD_VERSION.txt)"

echo "==> 开始交叉编译 (windows/386)"
GOOS=windows GOARCH=386 CGO_ENABLED=0 go build -o "../$OUTPUT" ./app

cd ..
echo "==> 编译完成: $OUTPUT"
file "$OUTPUT"
ls -lh "$OUTPUT"

echo ""
echo "==> 提示：将 $OUTPUT 拷贝到 Windows 7 (32位) 测试运行"
