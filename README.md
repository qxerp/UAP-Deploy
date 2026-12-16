# UAP-Deploy

> 语言 / Language：**简体中文** | [English](./README.en.md)

**UAP（统一应用平台 / Unified Application Platform）** — **面向制造业的超级应用平台，业务人员自主搭建工厂应用。**

**UAP-Deploy** 是 UAP 社区版的官方打包与安装部署仓库，支持三种安装包形态，帮助制造企业与开发者零门槛完成私有化落地，实现数据自主掌控、零乙方依赖。官网：[https://www.qxerp.com](https://www.qxerp.com)

## 配套开源代码仓库

- 后端仓库：**UAP-Server**（Go，`AGPL-3.0-only`）
- 前端仓库：**UAP-Web**（React，`Apache-2.0`）
- 打包与部署仓库：**UAP-Deploy**（`Apache-2.0`）

## 三种安装包形态对比

| 形态 | 目录 | 依赖 | 适用场景 |
| --- | --- | --- | --- |
| **Linux Docker Compose 版（推荐）** | [`linux-docker/`](./linux-docker/) | Docker 24+ / Compose v2 | Linux 服务器在线或离线生产部署，自带 MongoDB 副本集与 Nginx |
| **简化单机便携版（Lite）** | [`lite/`](./lite/) | 外部 MongoDB 5.0+ | 免 Docker、免 Nginx，单二进制直接托管前端，适合开发/轻量测试 |
| **Windows 安装包（.exe）** | [`windows/`](./windows/) | Windows 10/11 / Server x64 | 双击图形化安装向导，自动注册 Windows 服务并启动内置 MongoDB |

## 快速开始（Linux Docker Compose）

```bash
# 1. 并排克隆三个仓库（如需从源码本地打包镜像）
git clone https://github.com/qxerp/UAP-Server.git
git clone https://github.com/qxerp/UAP-Web.git
git clone https://github.com/qxerp/UAP-Deploy.git

# 2. 构建镜像（可选加 --offline-tar 导出离线安装包）
cd UAP-Deploy/linux-docker
./scripts/build-images.sh

# 3. 一键安装并启动
./scripts/install.sh
```

启动完成后访问 `http://localhost:8080`，默认初始账号：`admin` / `admin123`（**首次登录后请立即修改密码**）。

## 完整安装向导

请阅读完整安装与运维文档（包含简化版、Windows 安装包、Linux Docker Compose 在线/离线部署、备份恢复、HTTPS 反向代理及故障排查）：

- 简体中文：[完整安装向导（docs/INSTALL.md）](./docs/INSTALL.md)
- English：[Installation Guide (docs/INSTALL.en.md)](./docs/INSTALL.en.md)

## 许可证

本部署仓库采用 [Apache License 2.0](./LICENSE) 协议发布，版权归 **杭州览风网络科技有限公司** 所有。更多产品与商业版本信息请访问 [https://www.qxerp.com](https://www.qxerp.com)。
