# UAP-Deploy

> Language / 语言：[简体中文](./README.md) | **English**

**UAP (Unified Application Platform)** — **A Super Application Platform for Manufacturing, empowering business teams to build factory applications independently.**

**UAP-Deploy** is the **primary entry repository** for the UAP Community Edition. It provides turnkey packaging scripts, Linux Docker Compose / Lite portable / Windows `.exe` distributions, and bilingual installation guides so manufacturing teams and developers can self-host UAP with full data sovereignty and zero vendor lock-in. Official website: [https://www.qxerp.com](https://www.qxerp.com)

---

## Open-Source Repository Map

| Repository | Role | Stack & License | Audience |
| --- | --- | --- | --- |
| **[qxerp/UAP-Deploy](https://github.com/qxerp/UAP-Deploy)** *(this repo · Start Here)* | One-click install, packaging & ops | Docker / Shell / Inno Setup · `Apache-2.0` | Quick evaluation, production deployment, offline/desktop installers |
| **[qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)** | Open-source Go backend source | Go 1.25 + MongoDB · `AGPL-3.0-only` | Studying no-code/workflow architecture & backend customization |
| **[qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)** | Open-source React frontend source | React + Webpack · `Apache-2.0` | Studying visual form/view/workflow designers & UI customization |

---

## Want to Study the Source & Build Your Own No-Code Platform?

If you want to go beyond deployment and dive into how an enterprise no-code platform is engineered—dynamic schema modeling, multi-view worksheets, RBAC, and a durable workflow runtime—jump straight into the source repositories:

- **Backend Engine & Architecture → [qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)**
  - Explore dynamic worksheet metadata & row storage (`internal/worksheet`), the native Go + MongoDB workflow engine (`internal/workflow`), organization & row-level permissions (`internal/permission`, `internal/syscore`), chart aggregation (`internal/report`), application copy/import (`internal/packageops`), OpenAPI, and DingTalk/WeCom/Lark integrations.
- **Frontend Designers & UI → [qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)**
  - Explore the drag-and-drop form builder (`src/pages/widgetConfig`), multi-dimensional worksheet views (`src/pages/worksheet`), visual workflow canvas (`src/pages/workflow`), and custom pages / analytics dashboards (`src/pages/customPage`, `src/pages/Statistics`).

> Recommended path: launch a working stack in minutes with **UAP-Deploy**, then clone [UAP-Server](https://github.com/qxerp/UAP-Server) and [UAP-Web](https://github.com/qxerp/UAP-Web) to debug, learn, and build your own no-code platform.

---

## Packaging Modes

| Edition / Mode | Directory | Prerequisites | Best For |
| --- | --- | --- | --- |
| **Linux Docker Compose (Recommended)** | [`linux-docker/`](./linux-docker/) | Docker 24+ & Compose v2 | Online or air-gapped Linux servers (includes MongoDB replica set + Nginx) |
| **Lite Portable Bundle** | [`lite/`](./lite/) | External MongoDB 5.0+ | No Docker, no Nginx; single Go binary serving embedded frontend assets |
| **Windows Installer (.exe)** | [`windows/`](./windows/) | Windows 10/11 / Server x64 | GUI Inno Setup wizard with Windows Service and bundled MongoDB |

## Quick Start (Linux Docker Compose)

```bash
# 1. Clone all three repositories side by side (to build images from source)
git clone https://github.com/qxerp/UAP-Server.git
git clone https://github.com/qxerp/UAP-Web.git
git clone https://github.com/qxerp/UAP-Deploy.git

# 2. Build Docker images (add --offline-tar to export an air-gapped bundle)
cd UAP-Deploy/linux-docker
./scripts/build-images.sh

# 3. Run the one-click installer
./scripts/install.sh
```

Once ready, open `http://localhost:8080` and sign in with `admin` / `admin123` (**change the default password immediately after first login**).

## Complete Installation Guide

For step-by-step instructions covering Lite, Windows `.exe`, Linux Docker Compose (online & offline), backup/restore, HTTPS reverse proxy, and troubleshooting:

- English: [Installation Guide (docs/INSTALL.en.md)](./docs/INSTALL.en.md)
- 简体中文：[完整安装向导（docs/INSTALL.md）](./docs/INSTALL.md)

## License

This repository is licensed under the [Apache License 2.0](./LICENSE). Copyright © 2025-2026 **Hangzhou Lanfeng Network Technology Co., Ltd. (杭州览风网络科技有限公司)**. Visit [https://www.qxerp.com](https://www.qxerp.com) for Enterprise Edition and commercial licensing details.
