<h1 align="center">UAP — Nền tảng Ứng dụng Hợp nhất (Unified Application Platform)</h1>

<p align="center">
  <strong>Siêu nền tảng ứng dụng cho ngành sản xuất — Đội ngũ nghiệp vụ tự xây dựng ứng dụng nhà máy</strong>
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
  <a href="./README.md">📖 简体中文</a> | <a href="./README.en.md">📖 English</a> | <a href="./README.ja-JP.md">📖 日本語</a> | <a href="./README.ko-KR.md">📖 한국어</a> | <a href="./README.ar-SA.md">📖 العربية</a> | 📖 <strong>Tiếng Việt</strong>
</p>

---

## Tổng quan nền tảng

**Siêu nền tảng ứng dụng cho ngành sản xuất — Giúp đội ngũ nghiệp vụ tự xây dựng ứng dụng nhà máy không cần lập trình.**

**UAP (Unified Application Platform)** là nền tảng No-Code mã nguồn mở dành cho doanh nghiệp do **Hangzhou Lanfeng Network Technology Co., Ltd. (杭州览风网络科技有限公司)** phát triển. Không cần viết mã, đội ngũ vận hành nhà máy có thể kéo-thả biểu mẫu, giao diện đa chiều, quy trình phê duyệt và bảng điều khiển thống kê để nhanh chóng xây dựng các ứng dụng mua hàng, sản xuất, kho vận, kiểm tra chất lượng (IQC/IPQC/OQC) và bảo trì thiết bị.

**UAP-Deploy (kho lưu trữ này)** là **kho lưu trữ chính** để đóng gói và triển khai UAP Phiên bản Cộng đồng, cung cấp 3 gói cài đặt: **Linux Docker Compose (trực tuyến & ngoại tuyến)**, **Gói di động gọn nhẹ (Lite)** và **Trình cài đặt Windows (.exe)**. Phiên bản Cộng đồng chỉ yêu cầu **MongoDB** — không cần Kafka, Redis, MinIO hay OpenSearch.

✨✨✨ **Trang chủ chính thức** ✨✨✨ <a href="https://www.qxerp.com" target="_blank">https://www.qxerp.com</a>

✨✨✨ **Hướng dẫn cài đặt đầy đủ** ✨✨✨ [English Installation Guide](./docs/INSTALL.en.md) · [简体中文安装向导](./docs/INSTALL.md)

✨✨✨ **Nghiên cứu mã nguồn & Phát triển** ✨✨✨ [Backend UAP-Server](https://github.com/qxerp/UAP-Server) · [Frontend UAP-Web](https://github.com/qxerp/UAP-Web)

> Nếu UAP hữu ích với bạn, hãy tặng cho kho lưu trữ một **Star ⭐️** nhé! 🚀

---

## Tính năng nổi bật

- **Tự xây dựng ứng dụng nhà máy không cần chờ IT**: Phục vụ các nghiệp vụ mua hàng, báo cáo sản xuất, xuất nhập kho, kiểm soát chất lượng và kiểm tra thiết bị, loại bỏ phụ thuộc nhà cung cấp.
- **Biểu mẫu động & Chế độ xem đa chiều**: Hơn 30 loại trường dữ liệu, bảng con, liên kết giữa các bảng, quy tắc kiểm tra, đánh số tự động, mẫu in, xuất Excel và nhập/sao chép/khôi phục ứng dụng.
- **Công cụ Workflow Go gọn nhẹ chạy trên MongoDB**: Hỗ trợ kích hoạt theo sự kiện/lịch hẹn, phê duyệt nhiều cấp, rẽ nhánh điều kiện và tự động cập nhật bản ghi trên hàng đợi bền vững MongoDB (không cần Kafka/Redis).
- **Báo cáo thống kê & Cổng thông tin tùy chỉnh**: Xây dựng bảng điều khiển sản xuất, tỷ lệ đạt chất lượng và cảnh báo tồn kho theo thời gian thực.
- **Phân quyền chi tiết, Cộng tác & Tích hợp**: Phân quyền theo dòng và theo trường dữ liệu; tích hợp quản lý công việc, lịch, thư viện tệp, nhắn tin IM, DingTalk, WeCom, Lark/Feishu và OpenAPI (`/api/v1/open/*`).

---

## Bắt đầu nhanh (Linux Docker Compose)

```bash
# 1. Clone đồng thời 3 kho lưu trữ
git clone https://github.com/qxerp/UAP-Server.git
git clone https://github.com/qxerp/UAP-Web.git
git clone https://github.com/qxerp/UAP-Deploy.git

# 2. Build Docker image (thêm --offline-tar để xuất gói cài đặt ngoại tuyến)
cd UAP-Deploy/linux-docker
./scripts/build-images.sh

# 3. Cài đặt và khởi chạy bằng một lệnh
./scripts/install.sh
```

Truy cập `http://localhost:8080` và đăng nhập bằng tài khoản mặc định **`admin` / `admin123`** (**vui lòng đổi mật khẩu ngay sau lần đăng nhập đầu tiên**).

---

## Học mã nguồn & Tự xây dựng nền tảng No-Code của riêng bạn

| Tầng kiến trúc | Kho lưu trữ & Công nghệ | Điểm bắt đầu nên đọc |
| --- | --- | --- |
| **Backend Engine** | **[qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)** (Go 1.25 / MongoDB / `AGPL-3.0-only`) | `internal/worksheet`, `internal/workflow`, `internal/permission`, `internal/report`, `internal/packageops` |
| **Frontend Designer** | **[qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)** (React / Webpack / `Apache-2.0`) | `src/pages/widgetConfig`, `src/pages/worksheet`, `src/pages/workflow`, `src/pages/Statistics` |
| **Đóng gói & Vận hành** | **[qxerp/UAP-Deploy](https://github.com/qxerp/UAP-Deploy)** (Docker / Shell / Inno Setup / `Apache-2.0`) | `linux-docker/`, `lite/`, `windows/` |

---

## Giấy phép & Dịch vụ thương mại

- `UAP-Deploy` và `UAP-Web` phát hành theo **Apache License 2.0**; `UAP-Server` phát hành theo **GNU Affero General Public License v3.0 (`AGPL-3.0-only`)**. Bản quyền © 2025-2026 **Hangzhou Lanfeng Network Technology Co., Ltd. (杭州览风网络科技有限公司)**.
- Để tìm hiểu phiên bản Doanh nghiệp (tạo ứng dụng bằng AI, ETL, OpenSearch, OCR, mở rộng supOS, giấy phép thương mại), vui lòng truy cập **[https://www.qxerp.com](https://www.qxerp.com)**.
