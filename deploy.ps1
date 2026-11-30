$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Error "未检测到 docker，请先安装 Docker Desktop。"
    exit 1
}

$prevEap = $ErrorActionPreference
$ErrorActionPreference = "Continue"
docker info *> $null
$dockerExit = $LASTEXITCODE
$ErrorActionPreference = $prevEap

if ($dockerExit -ne 0) {
    Write-Host "检测到 Docker 守护进程尚未启动，正在执行 docker desktop start ..." -ForegroundColor Yellow
    docker desktop start
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Docker Desktop 启动失败，请手动打开 Docker Desktop 后重试。"
        exit 1
    }
    for ($i = 0; $i -lt 30; $i++) {
        $ErrorActionPreference = "Continue"
        docker info *> $null
        $ready = ($LASTEXITCODE -eq 0)
        $ErrorActionPreference = $prevEap
        if ($ready) { break }
        Start-Sleep -Seconds 2
    }
}

if ((-not (Test-Path ".env")) -and (Test-Path ".env.example")) {
    Copy-Item ".env.example" ".env"
    Write-Host "已从 .env.example 自动生成 .env 配置文件。" -ForegroundColor Cyan
}

foreach ($dir in @("files", "runtime", "spool")) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
    }
}

Write-Host "正在构建并启动 Tender Master 容器集群..." -ForegroundColor Cyan
docker compose @args up -d --build
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

$consolePort = "8788"
$apiPort = "8787"
if (Test-Path ".env") {
    foreach ($line in Get-Content ".env") {
        if ($line -match '^\s*CONSOLE_PORT\s*=\s*(\d+)') { $consolePort = $Matches[1] }
        if ($line -match '^\s*API_PORT\s*=\s*(\d+)') { $apiPort = $Matches[1] }
    }
}

Write-Host ""
Write-Host "Tender Master 已启动！" -ForegroundColor Green
Write-Host "  可视化管理控制台 : http://127.0.0.1:$consolePort/"
Write-Host "  管理端接口文档   : http://127.0.0.1:$consolePort/docs"
Write-Host "  独立开放查询 API : http://127.0.0.1:$apiPort/docs"
Write-Host ""
Write-Host "常用运维命令："
Write-Host "  查看日志 : docker compose logs -f console"
Write-Host "  停止服务 : docker compose down"
Write-Host "  开启后台定时调度与采集 Worker : docker compose --profile cluster up -d"
