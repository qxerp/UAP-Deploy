<h1 align="center">UAP — 统一应用平台 (Unified Application Platform)</h1>

<p align="center">
  <strong>面向制造业的超级应用平台，业务人员自主搭建工厂应用</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Go-1.25+-00ADD8.svg" alt="Go 1.25+">
  <img src="https://img.shields.io/badge/React-16.8+-61DAFB.svg" alt="React">
  <img src="https://img.shields.io/badge/MongoDB-5.0+-47A248.svg" alt="MongoDB 5.0+">
  <img src="https://img.shields.io/badge/Docker-Compose%20v2-2496ED.svg" alt="Docker Compose">
  <img src="https://img.shields.io/badge/License-Apache--2.0-green.svg" alt="License Apache-2.0">
  <img src="https://img.shields.io/github/stars/qxerp/UAP-Deploy?label=GitHub%20Stars" alt="GitHub Stars">
</p>

<p align="center">
  📖 <strong>简体中文</strong> | <a href="./README.en.md">📖 English</a> | <a href="./README.ja-JP.md">📖 日本語</a> | <a href="./README.ko-KR.md">📖 한국어</a> | <a href="./README.ar-SA.md">📖 العربية</a> | <a href="./README.vi-VN.md">📖 Tiếng Việt</a>
</p>

---

## 平台概述

**面向制造业的超级应用平台，让业务人员自主搭建工厂应用。**

**UAP（Unified Application Platform，统一应用平台）** 是由 **杭州览风网络科技有限公司** 开源的企业级无代码/零代码应用平台。无需编写代码，工厂业务人员即可通过可视化表单、多维视图、流程引擎与统计看板，快速搭建采购、生产、仓储、质量（IQC/IPQC/OQC）、设备巡检及集团协同应用。

**UAP-Deploy（本仓库）** 是 UAP 开源生态的**主推入口仓库**，提供 **Linux Docker Compose（在线/离线）**、**简化单机便携版（Lite）** 与 **Windows 图形化安装包（.exe）** 三种部署形态；社区版仅依赖 **MongoDB** 即可运行，无需 Kafka、Redis、MinIO 或 OpenSearch。

✨✨✨ **官方网站** ✨✨✨ <a href="https://www.qxerp.com" target="_blank">https://www.qxerp.com</a>

✨✨✨ **完整安装向导** ✨✨✨ [简体中文安装向导](./docs/INSTALL.md) · [English Installation Guide](./docs/INSTALL.en.md)

✨✨✨ **源码学习与二次开发** ✨✨✨ [后端源码 UAP-Server](https://github.com/qxerp/UAP-Server) · [前端源码 UAP-Web](https://github.com/qxerp/UAP-Web)

> 如果 UAP 对您有帮助，欢迎点一个 **Star ⭐️** 支持我们持续开源！🚀

---

## 核心特性

### 业务人员拖拽搭建工厂应用

围绕制造业高频场景（采购申请、生产报工、出入库台账、来料/过程/成品检验、设备点检与维修），业务人员无需依赖 IT 排期，通过拖拽控件即可快速搭建并随时迭代专属工厂应用，真正实现零乙方依赖。

### 强大的动态表单建模与多维视图

支持 30+ 种业务控件、主子表、跨表关联、业务规则、自动编号、选项集、自定义按钮与打印模板；同一份数据支持表格、看板、日历、画廊、层级等多维视图展示，并支持工作表 Excel 导出与应用导入、复制及回收站恢复。

### 轻量可靠的原生 Go 工作流引擎

社区版内置 Go 原生工作流运行时，支持表单事件触发、定时触发、多级审批、会签/或签、条件分支、自动写入记录与消息通知。消息总线基于 **纯 MongoDB 持久化** 实现，省去 Kafka、Redis 等重型中间件运维负担。

### 统计报表与自定义工作台

内置图表聚合引擎与自定义页面设计器，一键搭建车间生产看板、质量良率统计、库存预警与管理驾驶舱，支撑管理层实时决策。

### 完整组织权限、办公协作与开放集成

开箱提供多组织/部门/岗位/角色与行级、字段级数据权限，内置任务中心、日程、知识与文件库、动态讨论、即时消息（IM）与通知收件箱；原生支持钉钉、企业微信、飞书登录集成及外部 OpenAPI (`/api/v1/open/*`)。

---

## 快速开始

### 选择适合您的安装包形态

- **[Linux Docker Compose 版（推荐）](./linux-docker/)**：适合 Linux 生产与测试服务器，内置 MongoDB 单节点副本集与 Nginx，支持在线一键安装及 `--offline-tar` 离线安装包导出。
- **[简化单机便携版（Lite）](./lite/)**：免 Docker、免 Nginx，单 Go 二进制直接托管前端静态资源，仅需一个外部 MongoDB 5.0+ 即可启动。
- **[Windows 图形化安装包（.exe）](./windows/)**：基于 Inno Setup 6 的双语图形安装向导，自动注册 `UAPServer` Windows 系统服务并启动内置 MongoDB。

### 3 步体验（Linux Docker Compose）

```bash
# 1. 并排克隆三个仓库（从源码构建镜像）
git clone https://github.com/qxerp/UAP-Server.git
git clone https://github.com/qxerp/UAP-Web.git
git clone https://github.com/qxerp/UAP-Deploy.git

# 2. 打包 Docker 镜像（如需无网离线包，追加 --offline-tar）
cd UAP-Deploy/linux-docker
./scripts/build-images.sh

# 3. 一键安装并启动（自动生成随机 JWT 密钥并导入初始化种子）
./scripts/install.sh
```

启动完成后打开 `http://localhost:8080`，使用默认初始账号 **`admin` / `admin123`** 登录体验演示 CRM 应用（**首次登录后请立即修改密码**）。

详细配置、离线部署、备份恢复与 HTTPS 反向代理请阅读 [完整安装向导（docs/INSTALL.md）](./docs/INSTALL.md)。

---

## 产品架构

```mermaid
flowchart TB
  User["业务人员 / 工厂现场 / 管理员 (PC & H5)"] --> Web["UAP-Web (React / Nginx)"]
  Web -->|"HTTP / WebSocket"| Server["UAP-Server (Go 1.25 Standalone)"]
  subgraph Core["UAP-Server 核心引擎 (AGPL-3.0-only)"]
    Org["组织 / 角色 / 数据权限"]
    Sheet["动态工作表 / 视图 / 规则 / 打印 / 应用导入"]
    WF["原生工作流引擎 (纯 Mongo 持久总线)"]
    BI["统计图表 / 自定义页面"]
    Collab["任务 / 日程 / 知识文件库 / IM / 通知"]
    Third["钉钉 / 企微 / 飞书 / OpenAPI"]
  end
  Server --> Core
  Core --> Mongo[("MongoDB 5.0+ (元数据 / 行数据 / 工作流总线)")]
  Core --> LocalFS[("LocalFS 本地附件存储")]
```

---

## 能力全景

| 能力模块 | 核心功能与落地价值 |
| --- | --- |
| **应用与工作表建模** | 自定义控件、关联与子表、自动编号、校验规则、选项集、自定义按钮、打印模板、Excel 导出、应用导入/复制/回收站 |
| **多维视图与门户** | 表格、看板、日历、画廊、层级视图，支持自定义导航、应用角色与门户工作台 |
| **轻量工作流引擎** | 工作表事件/定时触发、多级审批、条件分支、增删改记录、消息通知；纯 MongoDB 总线，免 Kafka |
| **统计分析与页面** | 多维汇总图表、仪表盘与自定义页面，实时呈现生产、质量与库存指标 |
| **组织与精细权限** | 多组织、部门树、岗位、应用角色，支持按行过滤条件与字段级可见/可编辑授权 |
| **办公协作与消息** | 任务中心、日程管理、知识库/文件库、行级讨论、站内通知与实时 IM |
| **三方生态与开放 API** | 支持钉钉、企业微信、飞书登录与同步；提供 `/api/v1/open/*` 对外集成接口 |

💡 有功能建议或问题反馈？欢迎提交 [GitHub Issue](https://github.com/qxerp/UAP-Deploy/issues)。

---

## 研究源码，构建自己的零代码平台

UAP 采用清晰的前后端分离与模块化设计。如果您想深入学习零代码引擎实现、二次开发或构建自己的零代码平台，推荐按以下路线进入源码仓库：

| 层次 | 仓库与技术栈 | 推荐学习切入点 |
| --- | --- | --- |
| **后端引擎** | **[qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)**（Go 1.25 / MongoDB / `AGPL-3.0-only`） | `internal/worksheet`（表单与行引擎）、`internal/workflow`（Mongo 持久工作流）、`internal/permission`（权限）、`internal/report`（图表聚合）、`internal/packageops`（应用导入与复制） |
| **前端设计器** | **[qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)**（React / Ant Design / Webpack / `Apache-2.0`） | `src/pages/widgetConfig`（拖拽表单设计器）、`src/pages/worksheet`（多维视图）、`src/pages/workflow`（流程画布）、`src/pages/Statistics`（统计图表） |
| **部署与打包** | **[qxerp/UAP-Deploy](https://github.com/qxerp/UAP-Deploy)**（Docker / Shell / Inno Setup / `Apache-2.0`） | `linux-docker/`（容器编排与离线导出）、`lite/`（单二进制便携包）、`windows/`（Windows 服务安装包） |

---

## 开源协议与商业服务

- **开源协议**：
  - `UAP-Deploy` 与 `UAP-Web` 采用 **Apache License 2.0** 协议发布；
  - `UAP-Server` 采用 **GNU Affero General Public License v3.0 (`AGPL-3.0-only`)** 协议发布，版权归 **杭州览风网络科技有限公司** 所有。
- **企业版与商业授权**：
  - 如需企业级高可用集群（Kafka / Redis / MinIO）、AI 驱动快速应用生成、数据集成（ETL）、超级搜索（OpenSearch）、OCR 识别插件、supOS 扩展、应用导出/升级或商业闭源源码授权，请访问官网 **[https://www.qxerp.com](https://www.qxerp.com)** 联系我们。

## 使命与愿景

**让每一家制造企业都拥有自主可控、用得起、改得动的数字化应用底座。**

我们相信，制造业数字化转型不应被高昂的定制成本和长期的乙方锁定所束缚。通过开源 UAP，我们希望与制造企业、开发者和集成商一起，打造开放、轻量、可持续演进的统一应用平台，让一线业务人员能够亲手将工艺与管理经验沉淀为高质量的工厂应用。
