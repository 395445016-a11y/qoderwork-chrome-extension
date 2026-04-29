#!/bin/bash
# 1688 数字人设计系统 - 一键部署脚本

DEPLOY_DIR="/tmp/design-system-deploy"
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
NODE_DIR="/tmp/node-local/bin"

# 检查 Node.js
if [ ! -f "$NODE_DIR/node" ]; then
  echo "Node.js 未找到，正在下载..."
  curl -L -o /tmp/node.tar.gz "https://nodejs.org/dist/v20.18.0/node-v20.18.0-darwin-arm64.tar.gz"
  mkdir -p /tmp/node-local
  tar -xzf /tmp/node.tar.gz -C /tmp/node-local --strip-components=1
fi

export PATH="$NODE_DIR:$PATH"

# 检查 Vercel CLI
if ! command -v vercel &> /dev/null; then
  echo "Vercel CLI 未找到，正在安装..."
  npm install -g vercel
fi

# 复制最新文件到部署目录
mkdir -p "$DEPLOY_DIR"
cp "$PROJECT_DIR/design-system.html" "$DEPLOY_DIR/index.html"
cp "$PROJECT_DIR/design-tokens.css" "$DEPLOY_DIR/design-tokens.css"

echo "文件已更新，开始部署..."

# 部署到 Vercel
cd "$DEPLOY_DIR"
vercel --yes --prod

echo ""
echo "部署完成!"
