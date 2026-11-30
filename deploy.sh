#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v docker >/dev/null 2>&1; then
    echo "错误：未检测到 docker，请先安装 Docker Engine / Docker Desktop。" >&2
    exit 1
fi

if [ ! -f .env ] && [ -f .env.example ]; then
    cp .env.example .env
    echo "已从 .env.example 自动生成 .env 配置文件。"
fi

mkdir -p files runtime spool

echo "正在构建并启动 Tender Master 容器集群..."
docker compose "$@" up -d --build

CONSOLE_PORT=$(grep -E '^CONSOLE_PORT=' .env 2>/dev/null | tail -n1 | cut -d'=' -f2 | tr -d '\r ' || true)
API_PORT=$(grep -E '^API_PORT=' .env 2>/dev/null | tail -n1 | cut -d'=' -f2 | tr -d '\r ' || true)
CONSOLE_PORT=${CONSOLE_PORT:-8788}
API_PORT=${API_PORT:-8787}

echo ""
echo "✅ Tender Master 已启动！"
echo "  🖥️  可视化管理控制台 : http://127.0.0.1:${CONSOLE_PORT}/"
echo "  📄 管理端接口文档   : http://127.0.0.1:${CONSOLE_PORT}/docs"
echo "  🔌 独立开放查询 API : http://127.0.0.1:${API_PORT}/docs"
echo ""
echo "常用运维命令："
echo "  查看日志 : docker compose logs -f console"
echo "  停止服务 : docker compose down"
echo "  开启后台定时调度与采集 Worker : docker compose --profile cluster up -d"
