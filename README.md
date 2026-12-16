# UAP-Deploy

> 语言 / Language：**简体中文** | [English](./README.en.md)

**UAP（统一应用平台 / Unified Application Platform）** — **面向制造业的超级应用平台，业务人员自主搭建工厂应用。**

**UAP-Deploy** 是 UAP 开源社区版的**主推入口仓库**，提供开箱即用的打包脚本、Docker Compose / 便携单机版 / Windows 安装包及完整中英文安装向导，帮助制造企业与开发者零门槛完成私有化落地，实现数据自主掌控、零乙方依赖。官网：[https://www.qxerp.com](https://www.qxerp.com)

---

## 开源生态仓库导航

| 仓库 | 定位 | 技术栈 / 协议 | 适用人群 |
| --- | --- | --- | --- |
| **[qxerp/UAP-Deploy](https://github.com/qxerp/UAP-Deploy)**（本仓库 · 主推） | 一键安装、打包与运维入口 | Docker / Shell / Inno Setup · `Apache-2.0` | 快速体验、生产部署、制作离线/桌面安装包 |
| **[qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)** | 开源 Go 服务端核心源码 | Go 1.25 + MongoDB · `AGPL-3.0-only` | 学习无代码引擎/工作流架构、后端二次开发 |
| **[qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)** | 开源 Web 前端核心源码 | React + Webpack · `Apache-2.0` | 学习可视化表单/视图/流程设计器、前端定制 |

---

## 想深入研究源码，构建自己的零代码平台？

如果您不仅希望使用 UAP，还想学习企业级零代码/无代码平台的完整架构、表单引擎、动态数据建模与工作流运行时，进而打造属于自己的无代码平台，欢迎直接阅读并二次开发以下两个开源源码仓库：

- **后端架构与引擎学习 → [qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)**
  - 深入学习：动态工作表元数据与行数据建模（`internal/worksheet`）、原生 Go + MongoDB 持久化工作流引擎（`internal/workflow`）、组织与 RBAC 数据权限（`internal/permission` / `internal/syscore`）、统计图表聚合（`internal/report`）、应用复制与导入引擎（`internal/packageops`）、OpenAPI 与钉钉/企微/飞书集成。
- **前端设计器与交互学习 → [qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)**
  - 深入学习：拖拽式表单控件设计器（`src/pages/widgetConfig`）、多维视图与工作表交互（`src/pages/worksheet`）、可视化工作流画布（`src/pages/workflow`）、自定义页面与统计看板（`src/pages/customPage` / `src/pages/Statistics`）。

> 推荐学习路线：先通过本仓库 **5 分钟拉起完整环境**体验业务功能 → 再分别克隆 [UAP-Server](https://github.com/qxerp/UAP-Server) 与 [UAP-Web](https://github.com/qxerp/UAP-Web) 进行本地断点调试与定制开发。

---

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
