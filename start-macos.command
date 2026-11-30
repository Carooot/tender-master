#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"
mkdir -p runtime files spool
exec > >(tee -a runtime/deploy.log) 2>&1
trap 'echo "启动未完成，请查看 runtime/deploy.log 和 docker compose logs --tail=80。"' ERR

if ! command -v docker >/dev/null 2>&1; then
    echo "请先安装 Docker Desktop。"
    exit 1
fi
if ! docker info >/dev/null 2>&1; then
    open -a Docker
    echo "等待 Docker Desktop 启动……"
    for attempt in {1..60}; do
        if docker info >/dev/null 2>&1; then break; fi
        sleep 2
    done
fi
docker info >/dev/null
docker compose version
if [ ! -f .env ]; then
    cp .env.example .env
    chmod 600 .env
fi
docker compose config --quiet
echo "首次启动需要下载镜像并安装依赖，请保持联网。"
docker compose up -d --build --wait --wait-timeout 180
docker compose exec -T console python -m unittest discover -s tests
docker compose exec -T console python manage.py check
console_address=$(docker compose port console 8788 | tail -n 1)
api_address=$(docker compose port api 8787 | tail -n 1)
curl --fail --silent --show-error "http://${console_address}/" >/dev/null
curl --fail --silent --show-error "http://${api_address}/api/nets/power-grid/notices?size=1" >/dev/null
docker compose ps
echo "管理台：http://${console_address}/"
echo "查询 API：http://${api_address}/docs"
echo "启动和检查已完成。默认未启用后台定时采集。"
open "http://${console_address}/"
