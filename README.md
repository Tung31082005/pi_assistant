# Pi Assistant

Hệ thống điều khiển nhà thông minh sử dụng **Home Assistant** với giao diện **[Lovelace Mushroom](https://github.com/piitaya/lovelace-mushroom)**, tối ưu cho **Raspberry Pi 3 Model B** và màn hình cảm ứng **Raspberry Pi Official 7" Touch Display v1.1 (800×480)**.

---

## Kiến trúc đã chọn

* **Giao diện Dashboard:** [piitaya/lovelace-mushroom](https://github.com/piitaya/lovelace-mushroom) — Chỉnh sửa trực quan bằng Visual Editor ngay trong Home Assistant, nhẹ hơn các bộ theme/custom card phức tạp khác.
* **Cấu hình mẫu 800×480:** Xem file [`dashboards/pi_display_800x480.yaml`](./dashboards/pi_display_800x480.yaml).
* **Kiosk Client (khuyến nghị trên Pi 3B):** Raspberry Pi OS Lite + [leukipp/touchkio](https://github.com/leukipp/touchkio) (hoặc Chromium Kiosk tối giản).

```text
[ Home Assistant Server ]  <--- WebSocket / HTTP --->  [ Raspberry Pi 3B + Display v1.1 ]
(Mini PC / VM / Pi 4-5)      (Lovelace Mushroom)       (Raspberry Pi OS Lite + Kiosk)
```

> **Lưu ý:** Pi 3B chỉ có 1GB RAM. Khuyến nghị chạy Home Assistant Server ở thiết bị riêng, còn Pi 3B chỉ chạy Kiosk hiển thị để đảm bảo thao tác cảm ứng mượt mà.

---

## Hướng dẫn cài đặt nhanh

### Bước 1: Cài Mushroom trên Home Assistant
1. Mở Home Assistant → vào **HACS** → **Frontend**.
2. Tìm **Mushroom** (`piitaya/lovelace-mushroom`) → chọn **Download** và reload lại trình duyệt.

### Bước 2: Tạo Dashboard cho màn hình 800×480
1. Vào **Settings → Dashboards → Add Dashboard** (ví dụ đặt tên `Pi Display`).
2. Mở Dashboard vừa tạo → bấm biểu tượng bút chì (Edit) → menu 3 chấm góc phải → **Raw configuration editor**.
3. Dán nội dung từ [`dashboards/pi_display_800x480.yaml`](./dashboards/pi_display_800x480.yaml) vào và thay các `entity` (`light.living_room`, `climate.living_room`, `weather.forecast_home`, ...) bằng entity thực tế của bạn.
4. Sau đó bạn có thể chỉnh sửa tiếp hoàn toàn bằng giao diện kéo-thả (Visual Editor) của Mushroom.

### Bước 3: Tối ưu Raspberry Pi 3B + Display v1.1
* **Hệ điều hành:** Cài **Raspberry Pi OS Lite** (tránh bản Desktop đầy đủ để tiết kiệm RAM).
* **Bật ZRAM:** Giúp giảm nguy cơ crash trình duyệt khi Pi 3B chỉ có 1GB RAM.
* **Chế độ Kiosk:** Dùng [leukipp/touchkio](https://github.com/leukipp/touchkio) để tự động mở toàn màn hình, giữ phiên đăng nhập và điều khiển độ sáng đèn nền màn hình qua MQTT.
* **Mẹo giữ mượt:** Không dùng theme có `backdrop-filter: blur(...)`, hạn chế đặt nhiều biểu đồ lịch sử (`history-graph`) hoặc camera stream liên tục trên màn hình chính.

---

## Cấu trúc thư mục

```text
.
├── dashboards/
│   └── pi_display_800x480.yaml   # Mẫu Dashboard Mushroom tối ưu cho màn hình 7" 800x480
├── LICENSE                       # Apache License 2.0
└── README.md
```

---

## Giấy phép (License)

Dự án được phát hành theo giấy phép [Apache License 2.0](./LICENSE).
