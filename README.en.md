# UAP-Deploy

> Language / 语言：[简体中文](./README.md) | **English**

**UAP (Unified Application Platform)** — **A Super Application Platform for Manufacturing, empowering business teams to build factory applications independently.**

**UAP-Deploy** is the official packaging and deployment repository for the UAP Community Edition. It provides three distribution modes so manufacturing teams and developers can self-host UAP with full data sovereignty and zero vendor lock-in. Official website: [https://www.qxerp.com](https://www.qxerp.com)

## Companion Repositories

- Backend: **UAP-Server** (Go, `AGPL-3.0-only`)
- Frontend: **UAP-Web** (React, `Apache-2.0`)
- Packaging & Deployment: **UAP-Deploy** (`Apache-2.0`)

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
