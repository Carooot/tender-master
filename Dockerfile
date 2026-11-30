# ==============================================================================
# Stage 1: 构建 Vue 3 + Element Plus 可视化管理台静态产物
# ==============================================================================
FROM node:20-alpine AS web-builder

WORKDIR /web

ARG NPM_REGISTRY=""
COPY console/web/package.json console/web/package-lock.json ./
RUN if [ -n "$NPM_REGISTRY" ]; then npm config set registry "$NPM_REGISTRY"; fi \
    && npm ci

COPY console/web/ ./
RUN npm run build

# ==============================================================================
# Stage 2: Python 3.12 + uv + Chromium 无头浏览器运行环境
# ==============================================================================
FROM python:3.12-slim-bookworm

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

ARG APT_MIRROR=""
RUN if [ -n "$APT_MIRROR" ]; then \
        sed -i "s|http://deb.debian.org|$APT_MIRROR|g" /etc/apt/sources.list.d/debian.sources; \
    fi \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        chromium \
        chromium-driver \
        curl \
        fonts-wqy-zenhei \
        libgl1 \
        libglib2.0-0 \
        libgomp1 \
        tini \
    && rm -rf /var/lib/apt/lists/*

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONIOENCODING=utf-8 \
    UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    TZ=Asia/Shanghai \
    CHROME_PATH=/usr/bin/chromium \
    CHROMEDRIVER_PATH=/usr/bin/chromedriver \
    CRAWL_HEADLESS=1 \
    API_HOST=0.0.0.0 \
    PATH="/app/.venv/bin:$PATH"

WORKDIR /app

ARG UV_INDEX_URL=""
COPY pyproject.toml uv.lock README.md LICENSE ./
RUN if [ -n "$UV_INDEX_URL" ]; then \
        UV_INDEX_URL="$UV_INDEX_URL" uv sync --frozen --no-dev; \
    else \
        uv sync --frozen --no-dev; \
    fi

COPY . .
COPY --from=web-builder /web/dist /app/console/web/dist

RUN mkdir -p /app/files /app/runtime /app/spool

EXPOSE 8788 8787

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["python", "manage.py", "console"]
