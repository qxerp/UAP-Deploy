<h1 align="center">UAP — 統合アプリケーションプラットフォーム (Unified Application Platform)</h1>

<p align="center">
  <strong>製造業向けスーパーアプリケーションプラットフォーム — 現場の業務担当者が工場アプリを自ら構築</strong>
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
  <a href="./README.md">📖 简体中文</a> | <a href="./README.en.md">📖 English</a> | 📖 <strong>日本語</strong> | <a href="./README.ko-KR.md">📖 한국어</a> | <a href="./README.ar-SA.md">📖 العربية</a> | <a href="./README.vi-VN.md">📖 Tiếng Việt</a>
</p>

---

## プラットフォーム概要

**製造業向けスーパーアプリケーションプラットフォーム — 現場の業務担当者が工場アプリを自ら構築。**

**UAP（Unified Application Platform）** は、**杭州覧風網絡科技有限公司（Hangzhou Lanfeng Network Technology Co., Ltd.）** がオープンソースとして公開するエンタープライズ向けノーコードプラットフォームです。プログラミング不要で、購買・生産・倉庫・品質管理（IQC/IPQC/OQC）・設備点検などの工場業務アプリをドラッグ＆ドロップで迅速に構築・改善できます。

**UAP-Deploy（本リポジトリ）** は UAP オープンソースエコシステムの**メインエントリーリポジトリ**であり、**Linux Docker Compose（オンライン／オフライン）**、**Lite ポータブル版（Docker 不要）**、**Windows インストーラー（.exe）** の 3 種類のパッケージ形式を提供します。コミュニティ版は **MongoDB のみ** で動作し、Kafka・Redis・MinIO・OpenSearch は不要です。

✨✨✨ **公式サイト** ✨✨✨ <a href="https://www.qxerp.com" target="_blank">https://www.qxerp.com</a>

✨✨✨ **インストールガイド** ✨✨✨ [English Installation Guide](./docs/INSTALL.en.md) · [简体中文安装向导](./docs/INSTALL.md)

✨✨✨ **ソースコード学習・二次開発** ✨✨✨ [バックエンド UAP-Server](https://github.com/qxerp/UAP-Server) · [フロントエンド UAP-Web](https://github.com/qxerp/UAP-Web)

> UAP がお役に立ちましたら、ぜひ **Star ⭐️** で応援してください！🚀

---

## 主な特徴

### 現場の業務担当者が工場アプリを自律構築

購買申請、生産実績報告、入出庫管理、受入・工程・出荷検査、設備点検など製造現場の高頻度業務を、IT 部門の待ち時間なしにノーコードで構築・継続改善でき、ベンダーロックインを解消します。

### 動的フォーム設計と多次元ビュー

30 種類以上の入力コントロール、親子テーブル、テーブル間リレーション、入力検証ルール、自動採番、選択肢セット、カスタムボタン、印刷テンプレートに対応。同一データを一覧・カンバン・カレンダー・ギャラリー・階層ビューで表示でき、Excel エクスポートやアプリのインポート・複製・ゴミ箱復元も備えています。

### MongoDB のみで動く軽量 Go ワークフローエンジン

ネイティブ Go ワークフローランタイムを内蔵し、レコード更新／定期実行トリガー、多段階承認、条件分岐、自動データ更新、通知に対応。メッセージバスは **純粋な MongoDB 永続化** のみで動作し、Kafka や Redis の運用負荷を削減します。

### 統計ダッシュボードとカスタムポータル

チャート集計エンジンとカスタムページデザイナーにより、生産進捗ボード、歩留まり分析、在庫アラートをリアルタイムに可視化できます。

### 組織権限・コラボレーション・外部連携

マルチ組織、部署階層、役職、行／項目レベルの細粒度権限に加え、タスク管理、カレンダー、ナレッジ／ファイルドライブ、ディスカッション、リアルタイム IM、通知受信箱を搭載。DingTalk・WeCom・Lark/Feishu 連携と OpenAPI (`/api/v1/open/*`) にも対応しています。

---

## クイックスタート

### 配布パッケージの選択

- **[Linux Docker Compose 版（推奨）](./linux-docker/)**：MongoDB レプリカセットと Nginx を含む本番向け構成。オンライン導入および `--offline-tar` によるオフラインパッケージ作成に対応。
- **[Lite ポータブル版](./lite/)**：Docker・Nginx 不要。単一の Go バイナリがフロントエンド静的ファイルを直接配信し、外部 MongoDB 5.0+ のみで起動。
- **[Windows インストーラー（.exe）](./windows/)**：Inno Setup 6 ベースの GUI ウィザード。`UAPServer` Windows サービスと内蔵 MongoDB を自動セットアップ。

### 3 ステップで起動（Linux Docker Compose）

```bash
# 1. 3 つのリポジトリを並列にクローン
git clone https://github.com/qxerp/UAP-Server.git
git clone https://github.com/qxerp/UAP-Web.git
git clone https://github.com/qxerp/UAP-Deploy.git

# 2. Docker イメージをビルド（オフライン配布時は --offline-tar を追加）
cd UAP-Deploy/linux-docker
./scripts/build-images.sh

# 3. ワンクリックインストール（JWT 秘密鍵自動生成・初期シード投入）
./scripts/install.sh
```

起動後、`http://localhost:8080` にアクセスし、初期アカウント **`admin` / `admin123`** でログインしてください（**初回ログイン後ただちにパスワードを変更してください**）。

---

## システムアーキテクチャ

```mermaid
flowchart TB
  User["業務担当者 / 工場現場 / 管理者 (PC & H5)"] --> Web["UAP-Web (React / Nginx)"]
  Web -->|"HTTP / WebSocket"| Server["UAP-Server (Go 1.25 Standalone)"]
  subgraph Core["UAP-Server コアエンジン (AGPL-3.0-only)"]
    Org["組織 / ロール / データ権限"]
    Sheet["動的ワークシート / ビュー / ルール / 印刷 / アプリインポート"]
    WF["ネイティブワークフロー (MongoDB 永続バス)"]
    BI["統計チャート / カスタムページ"]
    Collab["タスク / カレンダー / ファイルドライブ / IM / 通知"]
    Third["DingTalk / WeCom / Lark / OpenAPI"]
  end
  Server --> Core
  Core --> Mongo[("MongoDB 5.0+")]
  Core --> LocalFS[("LocalFS 添付ファイル保存")]
```

---

## ソースコードを学び、独自のノーコードプラットフォームを構築

| レイヤー | リポジトリと技術スタック | 学習の出発点 |
| --- | --- | --- |
| **バックエンドエンジン** | **[qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)** (Go 1.25 / MongoDB / `AGPL-3.0-only`) | `internal/worksheet`、`internal/workflow`、`internal/permission`、`internal/report`、`internal/packageops` |
| **フロントエンドデザイナー** | **[qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)** (React / Webpack / `Apache-2.0`) | `src/pages/widgetConfig`、`src/pages/worksheet`、`src/pages/workflow`、`src/pages/Statistics` |
| **パッケージ・運用** | **[qxerp/UAP-Deploy](https://github.com/qxerp/UAP-Deploy)** (Docker / Shell / Inno Setup / `Apache-2.0`) | `linux-docker/`、`lite/`、`windows/` |

---

## ライセンスと商用サービス

- `UAP-Deploy` および `UAP-Web` は **Apache License 2.0**、`UAP-Server` は **GNU Affero General Public License v3.0 (`AGPL-3.0-only`)** で公開されています。著作権：**杭州覧風網絡科技有限公司（Hangzhou Lanfeng Network Technology Co., Ltd.）**。
- AI アプリ自動生成、データ統合（ETL）、OpenSearch 検索、OCR、supOS 拡張、HA クラスタリングや商用ライセンスについては **[https://www.qxerp.com](https://www.qxerp.com)** をご覧ください。
