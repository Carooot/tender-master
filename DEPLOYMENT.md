# 本机部署

源码上游：https://github.com/Lappercn/tender-master

个人副本：https://github.com/Carooot/tender-master

基于上游提交 `4f36b1d89f931a78a2525bff32bea4050fb169b8`，保留原作者 LICENSE 和完整源码。GitHub Fork 保留上游提交历史。本机目录来自源码 ZIP，不包含 Git 历史；需要版本开发时可另外 `git clone https://github.com/Carooot/tender-master.git`。

## 启动

Mac 安装 Docker Desktop 后，在本目录运行：

```bash
bash start-macos.command
```

脚本会启动 Docker Desktop、初始化 `.env`、构建镜像、等待三个服务健康、运行项目测试、验证数据库查询并打开管理台。首次启动需联网下载镜像和依赖。输出保存在 `runtime/deploy.log`；脚本只有全部检查成功才会显示完成。

- 管理台：http://127.0.0.1:8788/
- 查询 API：http://127.0.0.1:8787/docs

默认仅本机访问，不需要账号。未启用 `cluster`，不会自动开始定时采集。

## 保存与运维

MongoDB 使用 `tender-master_mongo_data` Docker 命名卷；`files/` 保存附件，`runtime/` 保存运行记录和节点配置，`spool/` 保存待回放数据。源码备份不包含数据库与这些运行数据。

```bash
docker compose ps
docker compose logs --tail=80 console api
docker compose stop
docker compose start
```

停止或重建容器不会删除命名卷和上述目录。不要使用 `docker compose down -v`，该命令会删除数据库卷。`.env` 和运行数据不提交 GitHub。

## 本次配置变更

- 两个服务端口只绑定 `127.0.0.1`。
- `NODE_FILE` 指向持久化的 `/app/runtime/nodes.json`，API 以只读方式挂载该目录。
- 增加 Mac 启动与验收入口。

## 2026-11-30 准备阶段验证

Compose 配置与 Bash 语法通过静态检查。Python 3.12.13 下现有 33 项离线测试中 28 项通过、5 项缺少本机 Selenium 依赖而报错，无断言失败。当前自动化会话没有访问 Docker 引擎的权限，尚未构建镜像或启动服务；以上启动脚本将在完整容器环境内重新运行全部测试和服务检查。
