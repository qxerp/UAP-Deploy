<h1 align="center">UAP — 통합 애플리케이션 플랫폼 (Unified Application Platform)</h1>

<p align="center">
  <strong>제조업을 위한 슈퍼 애플리케이션 플랫폼 — 현업 담당자가 직접 공장 애플리케이션을 구축</strong>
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
  <a href="./README.md">📖 简体中文</a> | <a href="./README.en.md">📖 English</a> | <a href="./README.ja-JP.md">📖 日本語</a> | 📖 <strong>한국어</strong> | <a href="./README.ar-SA.md">📖 العربية</a> | <a href="./README.vi-VN.md">📖 Tiếng Việt</a>
</p>

---

## 플랫폼 개요

**제조업을 위한 슈퍼 애플리케이션 플랫폼 — 현업 담당자가 직접 공장 애플리케이션을 구축합니다.**

**UAP (Unified Application Platform)** 는 **항저우 란펑 네트워크 테크놀로지(杭州览风网络科技有限公司)** 가 오픈소스로 제공하는 엔터프라이즈 노코드(No-Code) 플랫폼입니다. 코딩 없이 시각적 폼, 다차원 뷰, 워크플로 엔진, 통계 대시보드를 활용해 구매·생산·창고·품질관리(IQC/IPQC/OQC)·설비 점검 등 공장 업무 앱을 직접 구축하고 운영할 수 있습니다.

**UAP-Deploy (본 저장소)** 는 UAP 오픈소스 생태계의 **메인 진입 저장소**로, **Linux Docker Compose (온라인/오프라인)**, **Lite 포터블 패키지(Docker 불필요)**, **Windows 설치 프로그램(.exe)** 3가지 배포 방식을 제공합니다. 커뮤니티 에디션은 **MongoDB 단독**으로 실행되며 Kafka, Redis, MinIO, OpenSearch가 필요하지 않습니다.

✨✨✨ **공식 웹사이트** ✨✨✨ <a href="https://www.qxerp.com" target="_blank">https://www.qxerp.com</a>

✨✨✨ **설치 가이드** ✨✨✨ [English Installation Guide](./docs/INSTALL.en.md) · [简体中文安装向导](./docs/INSTALL.md)

✨✨✨ **소스 코드 학습 및 커스터마이징** ✨✨✨ [백엔드 UAP-Server](https://github.com/qxerp/UAP-Server) · [프론트엔드 UAP-Web](https://github.com/qxerp/UAP-Web)

> UAP가 도움이 되셨다면 **Star ⭐️** 로 응원해 주세요! 🚀

---

## 핵심 기능

### 현업 담당자가 직접 만드는 공장 애플리케이션

구매 요청, 생산 실적 보고, 입출고 재고, 수입/공정/출하 품질검사, 설비 점검 등 제조 현장의 핵심 프로세스를 IT 개발 대기 없이 드래그 앤 드롭으로 빠르게 구축하고 개선할 수 있습니다.

### 동적 폼 모델링 및 다차원 뷰

30종 이상의 컨트롤, 하위 테이블, 테이블 간 관계, 유효성 규칙, 자동 채번, 옵션 세트, 커스텀 버튼, 인쇄 템플릿을 지원합니다. 동일 데이터를 표·칸반·캘린더·갤러리·계층 뷰로 전환하며 Excel 내보내기, 앱 가져오기/복제/휴지통 복구를 제공합니다.

### MongoDB 기반 경량 Go 워크플로 엔진

네이티브 Go 워크플로 런타임을 내장해 레코드 트리거, 예약 트리거, 다단계 결재, 조건 분기, 자동 레코드 갱신 및 알림을 지원합니다. **순수 MongoDB 영속 메시지 버스**로 동작해 Kafka·Redis 없이 가볍게 운영할 수 있습니다.

### 통계 대시보드 및 커스텀 포털

내장 차트 집계 엔진과 커스텀 페이지 빌더로 생산 현황판, 품질 수율 분석, 재고 알림 대시보드를 실시간 구성합니다.

### 조직 권한, 협업 및 외부 연동

멀티 조직, 부서 트리, 직무, 행/필드 단위 세분화 권한과 작업 센터, 일정, 지식/파일 드라이브, 토론, 실시간 IM, 알림함을 제공합니다. DingTalk·WeCom·Lark/Feishu 연동 및 OpenAPI(`/api/v1/open/*`)를 기본 지원합니다.

---

## 빠른 시작

### 배포 방식 선택

- **[Linux Docker Compose (권장)](./linux-docker/)**: MongoDB 레플리카셋 + Nginx 포함, 온라인 설치 및 `--offline-tar` 오프라인 패키지 지원
- **[Lite 포터블 번들](./lite/)**: Docker/Nginx 불필요, 단일 Go 바이너리가 프론트엔드를 직접 서빙하며 외부 MongoDB 5.0+만으로 실행
- **[Windows 설치 프로그램 (.exe)](./windows/)**: Inno Setup 6 GUI 마법사로 `UAPServer` Windows 서비스 및 내장 MongoDB 자동 설치

### 3단계로 실행 (Linux Docker Compose)

```bash
# 1. 3개 저장소를 나란히 클론
git clone https://github.com/qxerp/UAP-Server.git
git clone https://github.com/qxerp/UAP-Web.git
git clone https://github.com/qxerp/UAP-Deploy.git

# 2. Docker 이미지 빌드 (오프라인 패키지는 --offline-tar 추가)
cd UAP-Deploy/linux-docker
./scripts/build-images.sh

# 3. 원클릭 설치 및 실행
./scripts/install.sh
```

실행 후 `http://localhost:8080` 에 접속해 기본 관리자 **`admin` / `admin123`** 으로 로그인하세요 (**최초 로그인 후 즉시 비밀번호를 변경하세요**).

---

## 소스 코드 학습 및 나만의 노코드 플랫폼 구축

| 계층 | 저장소 및 기술 스택 | 추천 학습 시작점 |
| --- | --- | --- |
| **백엔드 엔진** | **[qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)** (Go 1.25 / MongoDB / `AGPL-3.0-only`) | `internal/worksheet`, `internal/workflow`, `internal/permission`, `internal/report`, `internal/packageops` |
| **프론트엔드 디자이너** | **[qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)** (React / Webpack / `Apache-2.0`) | `src/pages/widgetConfig`, `src/pages/worksheet`, `src/pages/workflow`, `src/pages/Statistics` |
| **패키징 및 운영** | **[qxerp/UAP-Deploy](https://github.com/qxerp/UAP-Deploy)** (Docker / Shell / Inno Setup / `Apache-2.0`) | `linux-docker/`, `lite/`, `windows/` |

---

## 라이선스 및 상용 서비스

- `UAP-Deploy` 와 `UAP-Web` 은 **Apache License 2.0**, `UAP-Server` 는 **GNU Affero General Public License v3.0 (`AGPL-3.0-only`)** 라이선스를 따릅니다. 저작권: **杭州览风网络科技有限公司**.
- AI 앱 자동 생성, 데이터 통합(ETL), OpenSearch, OCR, supOS 확장, HA 클러스터링 및 상용 라이선스 문의는 **[https://www.qxerp.com](https://www.qxerp.com)** 을 방문해 주세요.
