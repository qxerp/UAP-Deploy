# UAP Community Edition — Complete Installation Guide

> Language / 语言：[简体中文](./INSTALL.md) | **English**

This guide covers packaging, installation, initial setup, backup/restore, HTTPS reverse proxying, and troubleshooting for all three distribution modes of the **UAP No-Code Platform (Community Edition)**.

> Community Edition requires **MongoDB only** (workflows run on a native MongoDB durable message bus and files are stored on `LocalFS`). Kafka, Redis, MinIO, and OpenSearch are not required.

---

## Table of Contents

1. [System Requirements](#1-system-requirements)
2. [Option 1: Linux Docker Compose (Recommended)](#2-option-1-linux-docker-compose-recommended)
3. [Option 2: Lite Portable Bundle (No Docker)](#3-option-2-lite-portable-bundle-no-docker)
4. [Option 3: Windows Installer (.exe)](#4-option-3-windows-installer-exe)
5. [First Login & Security Hardening](#5-first-login--security-hardening)
6. [Operations, Backup & Restore](#6-operations-backup--restore)
7. [Domain & HTTPS Reverse Proxy](#7-domain--https-reverse-proxy)
8. [Troubleshooting](#8-troubleshooting)

---

## 1. System Requirements

| Resource | Minimum (Evaluation) | Recommended (Team Production) |
| --- | --- | --- |
| CPU | 2 vCPU | 4+ vCPU |
| Memory | 4 GB (8 GB if building `UAP-Web` from source) | 8 GB+ |
| Disk | 20 GB free | 100 GB+ SSD |
| OS | Linux (Ubuntu 20.04+/Debian 11+/Rocky 8+), Windows 10/11/Server x64, macOS | Ubuntu 22.04 LTS |

---

## 2. Option 1: Linux Docker Compose (Recommended)

### 2.1 Prerequisites

- Docker 24+ with Docker Compose v2 (`docker compose version`)
- To build images from source, place `UAP-Server/`, `UAP-Web/`, and `UAP-Deploy/` side by side.

### 2.2 Online Build & One-Click Install

```bash
cd UAP-Deploy/linux-docker

# Step 1: Build uap-server:latest and uap-web:latest from source
./scripts/build-images.sh

# Step 2: Generate .env (with random 64-char JWT secret) and start the stack
./scripts/install.sh
```

The installer automatically:
1. Creates `linux-docker/.env` with a strong random `UAP_JWT_SECRET`.
2. Starts `mongo` (single-node replica set `uap-rs0`), `uap-server` (restoring the clean baseline seed `seed/qxerp-seed.archive` on first boot), and `uap-web` (Nginx).
3. Waits until `/health/ready` succeeds and prints the access URL.

### 2.3 Air-Gapped / Offline Linux Bundle

On a machine with internet access:

```bash
cd UAP-Deploy/linux-docker
./scripts/build-images.sh --tag 1.0.0 --offline-tar
```

This produces `UAP-Deploy/dist/uap-linux-docker-offline-1.0.0.tar.gz` containing all container images (`mongo`, `uap-server`, `uap-web`), configuration, scripts, and baseline seed.

Copy the archive to the air-gapped Linux host and run:

```bash
tar -xzf uap-linux-docker-offline-1.0.0.tar.gz
cd uap-linux-docker-offline-1.0.0/linux-docker
./scripts/install.sh
```

`install.sh` detects `images/uap-images.tar`, loads the images via `docker load`, and starts the stack.

### 2.4 Key Environment Variables (`linux-docker/.env`)

| Variable | Default | Description |
| --- | --- | --- |
| `UAP_PORT` | `8080` | Exposed HTTP port |
| `UAP_JWT_SECRET` | Auto-generated | **Required** 32+ char random secret for JWT signing |
| `UAP_DATA_DIR` | `./data` | Persistent host directory for MongoDB, files, and keys |
| `MONGO_IMAGE` | `mongo:7.0` | MongoDB image |
| `UAP_SERVER_IMAGE` | `uap-server:latest` | Backend image |
| `UAP_WEB_IMAGE` | `uap-web:latest` | Frontend image |

---

## 3. Option 2: Lite Portable Bundle (No Docker)

The Lite bundle packages `UAP-Server` as a single static binary serving `UAP-Web` assets directly from `webRoot`. You only need an external MongoDB 5.0+ instance—no Docker and no Nginx.

### 3.1 Build the Portable Archive

```bash
cd UAP-Deploy/lite

# Package for current OS/arch, or pass --os linux --arch amd64 / --os windows --arch amd64
./build-lite.sh --version 1.0.0 --os linux --arch amd64
```

Output: `UAP-Deploy/dist/uap-lite-1.0.0-linux-amd64.tar.gz`.

### 3.2 Extract & Run

1. Ensure MongoDB 5.0+ is running (single-node replica set `--replSet uap-rs0` recommended).
2. Extract the archive, adjust `mongo.uri` / `server.addr` in `config/config.yaml` if needed, and start:
   ```bash
   tar -xzf uap-lite-1.0.0-linux-amd64.tar.gz
   cd uap-lite-1.0.0-linux-amd64
   ./start.sh
   ```
   - `start.sh` automatically creates `data/keys/jwt.secret` on first run and restores `seed/qxerp-seed.archive`.
   - Open `http://localhost:8881`.

---

## 4. Option 3: Windows Installer (.exe)

A modern Inno Setup 6 GUI installer for Windows 10/11 and Windows Server x64 that bundles `uap-server.exe`, static frontend assets, and embedded MongoDB, registered as the `UAPServer` Windows Service.

### 4.1 Build Prerequisites

- Go 1.25+, Node.js 18+
- [Inno Setup 6](https://jrsoftware.org/isinfo.php) (`iscc` in `PATH`)
- Download MongoDB Community Server Windows `.zip` and place `mongod.exe` inside `UAP-Deploy/windows/vendor/mongo/`

### 4.2 Build the `.exe` Installer

```bash
cd UAP-Deploy/windows
make setup
```

Output: `UAP-Deploy/windows/build/uap-community-win-v1.0.0-*.exe`.

### 4.3 Install & Uninstall

- Run the `.exe` wizard (supports both English and Simplified Chinese):
  1. Installs binaries, frontend bundle, and baseline seed;
  2. Registers and starts the `UAPServer` Windows Service (listening on `http://127.0.0.1:9881`, embedded MongoDB on `27018`);
  3. Automatically opens your browser once `/health/ready` responds `200`.
- Uninstalling removes the service while **preserving `data/` and `config/`** to protect user data.

---

## 5. First Login & Security Hardening

1. **Default Administrator Account**: `admin` / `admin123` (seeded from `qxerp-seed.archive` with a default organization and demo CRM app).
2. **Immediate Actions After Login**:
   - Change the `admin` password immediately;
   - Ensure `UAP_JWT_SECRET` / `jwt.secret` is a unique 32+ character random string;
   - Place the service behind an HTTPS reverse proxy before exposing it publicly.

---

## 6. Operations, Backup & Restore

Under `UAP-Deploy/linux-docker/`:

```bash
# Container status & logs
./scripts/manage.sh status
./scripts/manage.sh logs
./scripts/manage.sh health

# Start / Stop / Restart
./scripts/manage.sh stop
./scripts/manage.sh start
./scripts/manage.sh restart

# Full backup (MongoDB + LocalFS files & keys)
./scripts/backup.sh

# Restore from a backup directory
./scripts/restore.sh ./backups/uap-backup-20261216-070000
```

---

## 7. Domain & HTTPS Reverse Proxy

When terminating TLS at an external Nginx / Caddy / Traefik proxy, forward traffic to `http://127.0.0.1:8080` (Docker) or `http://127.0.0.1:8881` (Lite) and preserve WebSocket upgrade headers:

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

## 8. Troubleshooting

- **Port conflict**: Change `UAP_PORT` in `linux-docker/.env` (or `server.addr` in `lite/config.yaml`) and restart.
- **MongoDB transaction errors (`Transaction numbers are only allowed on a replica set member`)**: Start MongoDB with `--replSet uap-rs0` and run `rs.initiate()`. The Docker Compose stack initializes this automatically.
- **Sessions invalidated after secret change**: Changing `UAP_JWT_SECRET` invalidates existing tokens; users simply sign in again.
- **Inspecting startup errors**: Run `./scripts/manage.sh logs uap-server` on Linux Docker, or check `logs/` and Windows Event Viewer on Windows.
