# UAP 社区版完整安装向导

> 语言 / Language：**简体中文** | [English](./INSTALL.en.md)

本文档提供 **UAP 无代码平台（社区版）** 三种安装包形态的完整打包、安装、初始化、备份恢复与排查指南。

> 社区版仅依赖 **MongoDB**（工作流采用纯 MongoDB 持久化总线，附件使用本地文件存储 `LocalFS`），无需 Kafka、Redis、MinIO 或 OpenSearch。

---

## 目录

1. [环境与硬件要求](#1-环境与硬件要求)
2. [方案一：Linux Docker Compose 安装（推荐）](#2-方案一linux-docker-compose-安装推荐)
3. [方案二：简化单机便携版（Lite，免 Docker）](#3-方案二简化单机便携版lite免-docker)
4. [方案三：Windows 图形化安装包（.exe）](#4-方案三windows-图形化安装包exe)
5. [首次登录与安全加固](#5-首次登录与安全加固)
6. [日常运维、备份与恢复](#6-日常运维备份与恢复)
7. [配置域名与 HTTPS 反向代理](#7-配置域名与-https-反向代理)
8. [常见问题排查](#8-常见问题排查)

---

## 1. 环境与硬件要求

| 规格 | 最低要求（测试/个人） | 推荐配置（团队生产） |
| --- | --- | --- |
| CPU | 2 vCPU | 4 vCPU+ |
| 内存 | 4 GB（源码构建前端需 8 GB） | 8 GB+ |
| 磁盘 | 20 GB 可用空间 | 100 GB+ SSD |
| 操作系统 | Linux (Ubuntu 20.04+/Debian 11+/Rocky 8+)、Windows 10/11/Server x64、macOS | Ubuntu 22.04 LTS |

---

## 2. 方案一：Linux Docker Compose 安装（推荐）

### 2.1 前置条件

- Docker 24+ 与 Docker Compose v2（执行 `docker compose version` 确认可用）
- 如需从源码打包镜像，准备同级目录：`UAP-Server/`、`UAP-Web/`、`UAP-Deploy/`

### 2.2 在线构建并一键安装

```bash
cd UAP-Deploy/linux-docker

# 第一步：从源码构建 uap-server:latest 和 uap-web:latest 镜像
./scripts/build-images.sh

# 第二步：一键初始化 .env（自动生成 64 位随机 JWT 密钥）并启动容器
./scripts/install.sh
```

脚本会自动：
1. 生成 `linux-docker/.env`（含随机 `UAP_JWT_SECRET`）；
2. 启动 `mongo`（单节点副本集 `uap-rs0`）、`uap-server`（自动导入基线种子 `seed/qxerp-seed.archive`）与 `uap-web`（Nginx）；
3. 轮询 `/health/ready` 直至就绪，并输出访问地址。

### 2.3 制作与部署离线安装包（无外网机房）

在有网络的构建机上执行：

```bash
cd UAP-Deploy/linux-docker
./scripts/build-images.sh --tag 1.0.0 --offline-tar
```

产物位于 `UAP-Deploy/dist/uap-linux-docker-offline-1.0.0.tar.gz`（已打包 `mongo`、`uap-server`、`uap-web` 全部镜像、配置与种子）。

将压缩包拷贝到离线 Linux 服务器后执行：

```bash
tar -xzf uap-linux-docker-offline-1.0.0.tar.gz
cd uap-linux-docker-offline-1.0.0/linux-docker
./scripts/install.sh
```

`install.sh` 会自动检测并 `docker load` 离线镜像包，再拉起全部服务。

### 2.4 常用环境变量（`linux-docker/.env`）

| 变量名 | 默认值 | 说明 |
| --- | --- | --- |
| `UAP_PORT` | `8080` | 对外暴露的 HTTP 端口 |
| `UAP_JWT_SECRET` | 自动随机生成 | **必填**，至少 32 位随机字符，用于签发登录 JWT |
| `UAP_DATA_DIR` | `./data` | MongoDB 数据、附件与密钥宿主机持久化目录 |
| `MONGO_IMAGE` | `mongo:7.0` | MongoDB 镜像 |
| `UAP_SERVER_IMAGE` | `uap-server:latest` | 后端镜像 |
| `UAP_WEB_IMAGE` | `uap-web:latest` | 前端镜像 |

---

## 3. 方案二：简化单机便携版（Lite，免 Docker）

简化版将 Go 后端编译为单个可执行文件，由后端内置 `webRoot` 直接托管前端静态资源，仅需一个可用的 MongoDB 5.0+ 实例，适合快速试用或轻量服务器。

### 3.1 打包便携压缩包

```bash
cd UAP-Deploy/lite

# 打包当前系统平台（或指定 --os linux --arch amd64 / --os windows --arch amd64）
./build-lite.sh --version 1.0.0 --os linux --arch amd64
```

产物：`UAP-Deploy/dist/uap-lite-1.0.0-linux-amd64.tar.gz`。

### 3.2 解压与运行

1. 确保本地或远端已启动 MongoDB 5.0+（推荐单节点副本集：`mongod --replSet uap-rs0`）。
2. 解压便携包并根据需要修改 `config/config.yaml` 中的 `mongo.uri` 与 `server.addr`：
   ```bash
   tar -xzf uap-lite-1.0.0-linux-amd64.tar.gz
   cd uap-lite-1.0.0-linux-amd64
   ./start.sh
   ```
   - `start.sh` 首次运行会自动生成并持久化 `data/keys/jwt.secret`，自动导入 `seed/qxerp-seed.archive`。
   - 启动后访问 `http://localhost:8881`。

---

## 4. 方案三：Windows 图形化安装包（.exe）

面向 Windows 10/11 与 Windows Server x64 的一键安装向导，内置 `uap-server.exe`、静态前端与嵌入式 MongoDB，并自动注册 Windows 系统服务 `UAPServer`。

### 4.1 打包前置条件

- Go 1.25+、Node.js 18+
- [Inno Setup 6](https://jrsoftware.org/isinfo.php)（确保 `iscc` 在 `PATH` 中）
- 下载 MongoDB Community Server Windows zip，将 `mongod.exe` 放入 `UAP-Deploy/windows/vendor/mongo/`

### 4.2 构建安装程序

```bash
cd UAP-Deploy/windows
make setup
```

生成的可执行安装程序位于 `UAP-Deploy/windows/build/uap-community-win-v1.0.0-*.exe`。

### 4.3 安装与卸载

- 双击 `.exe` 按向导完成安装（支持中文/英文界面），安装程序会自动：
  1. 解压程序、前端与基线种子；
  2. 注册并启动 Windows 服务 `UAPServer`（监听 `http://127.0.0.1:9881`，内置 MongoDB 监听 `27018`）；
  3. 等待服务健康就绪后自动打开浏览器。
- 卸载时自动停止并移除 `UAPServer` 服务，**保留 `data/` 与 `config/` 业务数据目录**以防误删。

---

## 5. 首次登录与安全加固

1. **初始管理员账号**：`admin` / `admin123`（来自干净基线 `qxerp-seed.archive`，自带默认组织与演示 CRM 应用）。
2. **首次登录后必做**：
   - 立即修改 `admin` 密码；
   - 确认 `UAP_JWT_SECRET` / `jwt.secret` 为独立生成的 32 位以上随机字符串；
   - 公网部署请勿直接裸露 HTTP 端口，建议前置 HTTPS 反向代理。

---

## 6. 日常运维、备份与恢复

在 `UAP-Deploy/linux-docker/` 目录下提供全套运维脚本：

```bash
# 查看容器状态
./scripts/manage.sh status

# 查看实时日志
./scripts/manage.sh logs

# 检查服务健康状态
./scripts/manage.sh health

# 启停 / 重启
./scripts/manage.sh stop
./scripts/manage.sh start
./scripts/manage.sh restart

# 一键全量备份（MongoDB + LocalFS 附件与密钥）
./scripts/backup.sh

# 从指定备份目录恢复
./scripts/restore.sh ./backups/uap-backup-20261216-070000
```

---

## 7. 配置域名与 HTTPS 反向代理

如需使用外部 Nginx / Caddy / Traefik 提供 HTTPS，请将流量转发到 `http://127.0.0.1:8080`（Docker 版）或 `http://127.0.0.1:8881`（Lite 版），并确保透传 WebSocket 头：

```nginx
location / {
    proxy_pass http://127.0.0.1:8080;
    proxy_http_version 1.1;
    proxy_set_header Host $http_host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "upgrade";
    client_max_body_size 100M;
}
```

---

## 8. 常见问题排查

- **端口冲突**：修改 `linux-docker/.env` 中的 `UAP_PORT`（或 `lite/config.yaml` 中的 `server.addr`）后重启即可。
- **MongoDB 事务报错（`Transaction numbers are only allowed on a replica set member`）**：请确保 MongoDB 以单节点副本集模式启动（`--replSet uap-rs0`）并执行过 `rs.initiate()`；Docker Compose 版已内置自动初始化。
- **忘记修改初始密钥或替换密钥后登录失效**：更换 `UAP_JWT_SECRET` 会使旧登录态失效，所有用户重新登录即可。
- **需要排查服务启动失败**：Docker 版运行 `./scripts/manage.sh logs uap-server`；Windows 版查看安装目录下的 `logs/` 与 Windows 事件查看器。
