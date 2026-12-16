<h1 align="center">UAP — Unified Application Platform</h1>

<p align="center">
  <strong>A Super Application Platform for Manufacturing — Empowering Business Teams to Build Factory Applications Independently</strong>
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
  <a href="./README.md">📖 简体中文</a> | 📖 <strong>English</strong> | <a href="./README.ja-JP.md">📖 日本語</a> | <a href="./README.ko-KR.md">📖 한국어</a> | <a href="./README.ar-SA.md">📖 العربية</a> | <a href="./README.vi-VN.md">📖 Tiếng Việt</a>
</p>

---

## Platform Overview

**A super application platform for manufacturing—empowering business teams to build factory applications independently.**

**UAP (Unified Application Platform)** is an open-source enterprise no-code platform built by **Hangzhou Lanfeng Network Technology Co., Ltd. (杭州览风网络科技有限公司)**. Without writing code, domain teams can visually build and iterate factory applications for procurement, production, warehousing, quality inspection (IQC/IPQC/OQC), equipment maintenance, and multi-plant collaboration.

**UAP-Deploy (this repository)** is the **primary entry repository** of the UAP open-source ecosystem, providing three turnkey packaging modes: **Linux Docker Compose (online & air-gapped)**, **Lite Portable Bundle**, and **Windows Installer (.exe)**. Community Edition requires **MongoDB only**—no Kafka, Redis, MinIO, or OpenSearch needed.

✨✨✨ **Official Website** ✨✨✨ <a href="https://www.qxerp.com" target="_blank">https://www.qxerp.com</a>

✨✨✨ **Installation Guide** ✨✨✨ [English Installation Guide](./docs/INSTALL.en.md) · [简体中文安装向导](./docs/INSTALL.md)

✨✨✨ **Source Code & Learning** ✨✨✨ [Backend UAP-Server](https://github.com/qxerp/UAP-Server) · [Frontend UAP-Web](https://github.com/qxerp/UAP-Web)

> If UAP is useful to you, please give this repository a **Star ⭐️**! 🚀

---

## Key Features

### Build Factory Applications Without Waiting on IT

Designed around manufacturing workflows—purchase requests, shop-floor reporting, warehouse inventory, quality inspection, and equipment checks—so business teams can assemble and evolve applications visually with zero vendor lock-in.

### Dynamic Worksheet Modeling & Multi-Dimensional Views

30+ field controls, subforms, cross-sheet relations, business rules, auto-numbering, option sets, custom action buttons, and print templates. View the same dataset as grids, kanban boards, calendars, galleries, or hierarchies, with Excel export, application import, copy, and recycle-bin recovery.

### Lightweight Native Go Workflow Engine

A native Go workflow runtime supporting record triggers, scheduled triggers, multi-stage approvals, branching, automated record updates, and notifications. Runs on a **durable MongoDB message bus** with zero dependency on Kafka or Redis.

### Analytics Dashboards & Custom Workspaces

Built-in chart aggregation and custom page builder for real-time shop-floor boards, quality yield analytics, and inventory alerts.

### Enterprise RBAC, Collaboration & Integrations

Multi-organization structure, departments, roles, row- and field-level permissions, plus Task Center, Calendar, Knowledge/File Drive, Discussions, IM, and Inbox. Includes native DingTalk, WeCom, Lark/Feishu integrations and REST OpenAPI (`/api/v1/open/*`).

---

## Quick Start

### Choose a Packaging Mode

- **[Linux Docker Compose (Recommended)](./linux-docker/)**: Production-ready stack with MongoDB replica set and Nginx; supports online install and `--offline-tar` air-gapped bundles.
- **[Lite Portable Bundle](./lite/)**: Single Go binary serving embedded frontend assets against an external MongoDB 5.0+ instance—no Docker or Nginx required.
- **[Windows Installer (.exe)](./windows/)**: Bilingual Inno Setup 6 GUI wizard that registers the `UAPServer` Windows Service with bundled MongoDB.

### Launch in 3 Steps (Linux Docker Compose)

```bash
# 1. Clone all three repositories side by side
git clone https://github.com/qxerp/UAP-Server.git
git clone https://github.com/qxerp/UAP-Web.git
git clone https://github.com/qxerp/UAP-Deploy.git

# 2. Build Docker images (append --offline-tar for an air-gapped tarball)
cd UAP-Deploy/linux-docker
./scripts/build-images.sh

# 3. Install & start (auto-generates JWT secret and restores baseline seed)
./scripts/install.sh
```

Open `http://localhost:8080` and sign in with **`admin` / `admin123`** (**change the default password immediately after first login**).

See the [Complete Installation Guide (docs/INSTALL.en.md)](./docs/INSTALL.en.md) for offline deployment, backup/restore, HTTPS reverse proxy, and troubleshooting.

---

## Product Architecture

```mermaid
flowchart TB
  User["Business Teams / Shop Floor / Admins (PC & H5)"] --> Web["UAP-Web (React / Nginx)"]
  Web -->|"HTTP / WebSocket"| Server["UAP-Server (Go 1.25 Standalone)"]
  subgraph Core["UAP-Server Core Engine (AGPL-3.0-only)"]
    Org["Org / Roles / Data Permissions"]
    Sheet["Dynamic Worksheets / Views / Rules / Print / App Import"]
    WF["Native Workflow Runtime (MongoDB Durable Bus)"]
    BI["Charts / Custom Pages"]
    Collab["Tasks / Calendar / File Drive / IM / Inbox"]
    Third["DingTalk / WeCom / Lark / OpenAPI"]
  end
  Server --> Core
  Core --> Mongo[("MongoDB 5.0+ (Metadata / Rows / Workflow Bus)")]
  Core --> LocalFS[("LocalFS File Storage")]
```

---

## Capabilities Overview

| Capability | What It Enables |
| --- | --- |
| **Application & Form Modeling** | 30+ controls, subforms, relations, auto-numbering, validation rules, option sets, custom buttons, print templates, Excel export, app import/copy/recycle bin |
| **Multi-Dimensional Views** | Grid, kanban, calendar, gallery, and hierarchy views with customizable navigation and workspaces |
| **Lightweight Workflow Engine** | Record & schedule triggers, multi-level approvals, branching, automated CRUD, notifications over a pure MongoDB bus |
| **Analytics & Custom Pages** | Real-time charts, KPI dashboards, and custom portals for production, quality, and inventory |
| **Fine-Grained RBAC** | Multi-organization, department trees, jobs, app roles, row filters, and field-level read/write permissions |
| **Workspace & Collaboration** | Task Center, Calendar, Knowledge/File Drive, row discussions, inbox notifications, and real-time IM |
| **Ecosystem & OpenAPI** | DingTalk, WeCom, and Lark/Feishu authentication & sync, plus external REST APIs (`/api/v1/open/*`) |

💡 Have feedback or a feature request? [Open an issue](https://github.com/qxerp/UAP-Deploy/issues).

---

## Study the Source & Build Your Own No-Code Platform

UAP cleanly separates frontend, backend, and deployment. If you want to learn how an enterprise no-code platform is built—or build your own platform on top of it—explore the source repositories:

| Layer | Repository & Stack | Where to Start Reading |
| --- | --- | --- |
| **Backend Engine** | **[qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)** (Go 1.25 / MongoDB / `AGPL-3.0-only`) | `internal/worksheet` (form & row engine), `internal/workflow` (MongoDB workflow runtime), `internal/permission` (RBAC), `internal/report` (charts), `internal/packageops` (app import & copy) |
| **Frontend Designers** | **[qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)** (React / Ant Design / Webpack / `Apache-2.0`) | `src/pages/widgetConfig` (drag-and-drop form builder), `src/pages/worksheet` (views), `src/pages/workflow` (workflow canvas), `src/pages/Statistics` (analytics) |
| **Packaging & Ops** | **[qxerp/UAP-Deploy](https://github.com/qxerp/UAP-Deploy)** (Docker / Shell / Inno Setup / `Apache-2.0`) | `linux-docker/` (Compose & offline export), `lite/` (portable binary), `windows/` (Windows installer) |

---

## License & Commercial Services

- **Open-Source Licenses**:
  - `UAP-Deploy` and `UAP-Web` are licensed under **Apache License 2.0**.
  - `UAP-Server` is licensed under **GNU Affero General Public License v3.0 (`AGPL-3.0-only`)**. Copyright © 2025-2026 **Hangzhou Lanfeng Network Technology Co., Ltd. (杭州览风网络科技有限公司)**.
- **Enterprise Edition & Commercial Licensing**:
  - For AI-driven application generation, Data Integration / ETL, Super Search (OpenSearch), OCR plugins, supOS extensions, application export/upgrade, HA clustering (Kafka / Redis / MinIO), or commercial source licensing, visit **[https://www.qxerp.com](https://www.qxerp.com)**.

## Mission & Vision

**Make an autonomous, affordable, and adaptable digital application foundation accessible to every manufacturer.**

We believe manufacturing digital transformation should not be held back by prohibitive custom development costs or vendor lock-in. By open-sourcing UAP, we aim to build an open, lightweight, and continuously evolving application platform with the community—empowering domain experts to turn operational know-how directly into reliable factory software.
