# Báo cáo Lab 2: Thiết lập Môi trường DevOps & Áp dụng Nguyên tắc CALMS

- **Sinh viên:** Nguyễn Hồng Phúc (`DTC235180142`) — Lớp `KTPM.K22B`
- **Môn học:** Vận hành & Bảo trì Phần mềm (DevOps 2026)

---

## 1. Bước 2 — Giải pháp Tự động hóa (Automation)
- **Bài toán:** Team 5 người cài đặt môi trường dev thủ công mất 2 giờ mỗi khi có thành viên mới.
- **Giải pháp:** Viết script tự động hóa `setup-dev-env.ps1` / `setup-dev-env.sh` kiểm tra công cụ tiên quyết (`Git`, `Node.js`, `Docker`), tự tạo cấu trúc thư mục chuẩn (`src/`, `tests/`, `docs/`), khởi tạo Git repository và sinh `.gitignore` chỉ trong vài giây. Kết hợp `Dockerfile` để đồng nhất môi trường chạy.

---

## 2. Bước 3 — So sánh Nguyên tắc Lean với Docker

| Không có Docker (Lãng phí) | Có Docker (Lean) |
|---|---|
| Cài Node.js & thư viện thủ công trên từng máy | Đóng gói sẵn Node.js `v18-alpine` + code trong 1 image |
| Lỗi *"Trên máy tôi chạy được mà!"* | Container chạy đồng nhất 100% trên Windows, macOS, Linux |
| Mất 30–120 phút cài đặt môi trường mới | `docker run -d -p 3000:3000 devops-lab2-app` trong ~2 giây |
| Khác biệt phiên bản runtime giữa Dev và Prod | Cố định phiên bản chính xác trong `Dockerfile` |

- **Trả lời câu hỏi Notes (3.3):** Khi gửi Docker image `devops-lab2-app` cho developer khác chạy trên máy họ (dù là Windows, macOS hay Linux), kết quả JSON trả về vẫn có `"node_version": "v18.x.x"` và `"platform": "linux"` giống hệt nhau, hoàn toàn không phụ thuộc OS hay Node.js cài trên máy host.

---

## 3. Bước 4 — DevOps Toolchain Map & Bảng Tổng kết CALMS

### 3.1 Bảng Công cụ theo Giai đoạn DevOps

| Giai đoạn | Công cụ | Lab áp dụng | Mục đích |
|-----------|---------|:-----------:|----------|
| **Plan** | GitHub Projects / Issues | Lab 1, 5 | Quản lý công việc, backlog, roadmap |
| **Code** | Git, GitHub, VS Code | Lab 1, 2, 5 | Quản lý phiên bản mã nguồn, Git Flow, Code Review |
| **Build** | Maven, Docker Build | Lab 2, 7, 8 | Biên dịch code, đóng gói `.jar` & Docker image |
| **Test** | JUnit 5, Postman/Newman, SonarQube, OWASP ZAP | Lab 6, 7 | Unit Test, API Functional Test, SAST & DAST |
| **Release / Artifact** | Nexus Repository, Docker Hub | Lab 7, 8 | Lưu trữ và quản lý phiên bản `.jar` & container image |
| **Deploy & Infra** | GitHub Actions, Jenkins, Terraform, Ansible, Kubernetes | Lab 1, 3, 4, 8, 9 | CI/CD tự động, IaC, Config Management & Container Orchestration |
| **Operate & Monitor** | `kubectl logs/top/events`, Docker Healthcheck | Lab 8, 9 | Giám sát trạng thái, self-healing, rolling update & rollback |

### 3.2 Áp dụng 5 Trụ cột CALMS trong Thực tế

| Nguyên tắc | Hoạt động thực hành đã áp dụng | Lab |
|---|---|:-:|
| **C**ulture | Phối hợp nhóm qua Git Flow, Pull Request & Code Review | Lab 5 |
| **A**utomation | Viết `setup-dev-env.ps1`/`.sh` và CI/CD Pipeline tự động build-test-deploy | Lab 1, 2, 7, 8 |
| **L**ean | Đóng gói ứng dụng bằng Docker (multi-stage) & cấu hình tự động với Ansible | Lab 2, 4, 8 |
| **M**easurement | Đo thời gian phản hồi API (Newman), chất lượng code (SonarQube), lỗ hổng (ZAP) | Lab 6, 7 |
| **S**haring | Tài liệu hóa `README.md`, vẽ Toolchain Map, chia sẻ tri thức qua PR Review | Lab 2, 5, 9 |

---

## 4. Bước 5 — CALMS Self-Assessment & Kế hoạch Cải thiện

### 4.1 Bảng Tự Đánh giá DevOps Maturity

| Nguyên tắc | Mức đánh giá hiện tại | Điểm (/5) |
|---|---|:---:|
| **C**ulture | Áp dụng nhánh `feature/*`, Pull Request & review code rõ ràng trên GitHub | **4 / 5** |
| **A**utomation | Đã tự động hóa setup môi trường, CI/CD với GitHub Actions & Jenkins | **4 / 5** |
| **L**ean | Sử dụng Docker, Docker Compose, Ansible và Kubernetes để chuẩn hóa môi trường | **4 / 5** |
| **M**easurement | Đã đo test report, SAST/DAST và healthcheck; cần bổ sung Prometheus/Grafana | **3 / 5** |
| **S**haring | Repository có `README.md`, sơ đồ kiến trúc và hướng dẫn chạy tái lập được | **4 / 5** |
| **TỔNG ĐIỂM** | | **19 / 25** |

### 4.2 Ba Hành động Cụ thể để Cải thiện DevOps Maturity
1. **Tăng cường Measurement (Giám sát thời gian thực):** Tích hợp Prometheus + Grafana và cảnh báo tự động (Alerting) cho các microservices chạy trên Kubernetes.
2. **Chuẩn hóa Automation & Shift-Left Security:** Đưa bước quét bảo mật SAST (SonarQube) và DAST (OWASP ZAP) thành Quality Gate bắt buộc trên mọi Pull Request trước khi cho phép merge vào `main`.
3. **Mở rộng Sharing & IaC:** Chuẩn hóa toàn bộ tài liệu Runbook vận hành, đóng gói Helm Chart / Ansible Roles dùng chung để thành viên mới dựng toàn bộ hệ thống chỉ bằng 1 lệnh.
