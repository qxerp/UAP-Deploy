<h1 align="center">UAP — منصة التطبيقات الموحدة (Unified Application Platform)</h1>

<p align="center">
  <strong>منصة تطبيقات فائقة لقطاع التصنيع — تمكّن فرق الأعمال من بناء تطبيقات المصانع ذاتيًا بدون برمجة</strong>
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
  <a href="./README.md">📖 简体中文</a> | <a href="./README.en.md">📖 English</a> | <a href="./README.ja-JP.md">📖 日本語</a> | <a href="./README.ko-KR.md">📖 한국어</a> | 📖 <strong>العربية</strong> | <a href="./README.vi-VN.md">📖 Tiếng Việt</a>
</p>

---

## نظرة عامة على المنصة

**منصة تطبيقات فائقة لقطاع التصنيع — تمكّن فرق الأعمال من بناء تطبيقات المصانع بشكل مستقل.**

**UAP (Unified Application Platform)** هي منصة مؤسسية مفتوحة المصدر بدون برمجة (No-Code) طورتها شركة **Hangzhou Lanfeng Network Technology Co., Ltd. (杭州览风网络科技有限公司)**. تتيح لفرق المصانع بناء وتطوير تطبيقات المشتريات، الإنتاج، المستودعات، فحص الجودة (IQC/IPQC/OQC)، وصيانة المعدات مرئيًا دون الحاجة لكتابة الشيفرة البرمجية.

**UAP-Deploy (هذا المستودع)** هو **المستودع الرئيسي** لتنصيب وتوزيع إصدار المجتمع من UAP، ويوفر ثلاث حزم توزيع: **Linux Docker Compose (متصل وغير متصل بالإنترنت)**، و**الحزمة المحمولة الخفيفة (Lite)**، و**مثبّت Windows (.exe)**. يعتمد إصدار المجتمع على **MongoDB فقط** دون الحاجة إلى Kafka أو Redis أو MinIO أو OpenSearch.

✨✨✨ **الموقع الرسمي** ✨✨✨ <a href="https://www.qxerp.com" target="_blank">https://www.qxerp.com</a>

✨✨✨ **دليل التثبيت الكامل** ✨✨✨ [English Installation Guide](./docs/INSTALL.en.md) · [简体中文安装向导](./docs/INSTALL.md)

✨✨✨ **دراسة الشيفرة المصدرية والتطوير** ✨✨✨ [الخادم UAP-Server](https://github.com/qxerp/UAP-Server) · [الواجهة الأمامية UAP-Web](https://github.com/qxerp/UAP-Web)

> إذا كانت منصة UAP مفيدة لك، يسعدنا دعمك بمنح المستودع **نجمة Star ⭐️**! 🚀

---

## أبرز المزايا

- **بناء تطبيقات المصانع بدون برمجة**: تصميم نماذج المشتريات والإنتاج والمستودعات والجودة بالسحب والإفلات دون الاعتماد على الموردين.
- **نماذج ديناميكية وعروض متعددة الأبعاد**: أكثر من 30 أداة إدخال، جداول فرعية، علاقات بين الجداول، قواعد تحقق، ترقيم تلقائي، قوالب طباعة، تصدير Excel، واستيراد/نسخ التطبيقات.
- **محرك سير عمل خفيف بـ Go + MongoDB**: دعم الموافقات متعددة المراحل، التفرعات الشرطية، والتحديث التلقائي للسجلات عبر ناقل رسائل دائم على MongoDB فقط.
- **لوحات التحليل والصفحات المخصصة**: رسوم بيانية فورية ومؤشرات أداء للإنتاج والجودة والمخزون.
- **صلاحيات دقيقة وتعاون وتكاملات**: صلاحيات على مستوى الصف والحقل، مهام، تقويم، مكتبة ملفات، محادثات فورية، وتكامل مع DingTalk وWeCom وLark وOpenAPI (`/api/v1/open/*`).

---

## البدء السريع (Linux Docker Compose)

```bash
# 1. استنساخ المستودعات الثلاثة
git clone https://github.com/qxerp/UAP-Server.git
git clone https://github.com/qxerp/UAP-Web.git
git clone https://github.com/qxerp/UAP-Deploy.git

# 2. بناء صور Docker (أضف --offline-tar لإنشاء حزمة تثبيت غير متصلة بالإنترنت)
cd UAP-Deploy/linux-docker
./scripts/build-images.sh

# 3. التثبيت والتشغيل بنقرة واحدة
./scripts/install.sh
```

افتح `http://localhost:8080` وسجّل الدخول باستخدام الحساب الافتراضي **`admin` / `admin123`** (**يرجى تغيير كلمة المرور فورًا بعد أول تسجيل دخول**).

---

## دراسة الشيفرة وبناء منصتك الخاصة بدون برمجة

| الطبقة | المستودع والتقنيات | نقطة البداية المقترحة |
| --- | --- | --- |
| **محرك الخادم** | **[qxerp/UAP-Server](https://github.com/qxerp/UAP-Server)** (Go 1.25 / MongoDB / `AGPL-3.0-only`) | `internal/worksheet`, `internal/workflow`, `internal/permission`, `internal/report`, `internal/packageops` |
| **مصمم الواجهة** | **[qxerp/UAP-Web](https://github.com/qxerp/UAP-Web)** (React / Webpack / `Apache-2.0`) | `src/pages/widgetConfig`, `src/pages/worksheet`, `src/pages/workflow`, `src/pages/Statistics` |
| **التغليف والتشغيل** | **[qxerp/UAP-Deploy](https://github.com/qxerp/UAP-Deploy)** (Docker / Shell / Inno Setup / `Apache-2.0`) | `linux-docker/`, `lite/`, `windows/` |

---

## الترخيص والخدمات التجارية

- يخضع `UAP-Deploy` و`UAP-Web` لرخصة **Apache License 2.0**، ويخضع `UAP-Server` لرخصة **GNU Affero General Public License v3.0 (`AGPL-3.0-only`)**. حقوق النشر © 2025-2026 **Hangzhou Lanfeng Network Technology Co., Ltd. (杭州览风网络科技有限公司)**.
- للاستفسار عن إصدار المؤسسات (توليد التطبيقات بالذكاء الاصطناعي، ETL، OpenSearch، OCR، التراخيص التجارية) يرجى زيارة **[https://www.qxerp.com](https://www.qxerp.com)**.
