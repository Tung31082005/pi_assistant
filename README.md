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

### Bước 1: Flash thẻ nhớ cho Raspberry Pi 3B
1. Mở **Raspberry Pi Imager** trên máy tính.
2. Chọn thiết bị **Raspberry Pi 3** → Hệ điều hành **Raspberry Pi OS Lite (64-bit, Bookworm)** → Chọn thẻ nhớ (`E:\`).
3. Trong phần **OS Customisation**, bật sẵn **SSH** và điền thông tin **Wi-Fi**.
4. Flash xong, cắm thẻ nhớ vào Pi 3B (đã gắn màn hình Display v1.1) và cấp nguồn.

### Bước 2: Chạy script cài đặt tự động (All-in-One trên Pi 3B)
SSH vào Pi 3B và chạy các lệnh sau:

```bash
git clone https://github.com/Tung31082005/pi_assistant.git
cd pi_assistant
chmod +x scripts/setup_pi3_all_in_one.sh
./scripts/setup_pi3_all_in_one.sh
```

Script sẽ tự động:
* Bật **ZRAM (`zstd`)** để tối ưu 1GB RAM trên Pi 3B.
* Cấu hình `gpu_mem=128` trong `config.txt` cho màn hình Display v1.1.
* Cài **Docker** và khởi chạy **Home Assistant Container** + **Mosquitto MQTT** ([`docker-compose.yml`](./docker-compose.yml)).
* Cài **[TouchKio](https://github.com/leukipp/touchkio)** để hiển thị Dashboard 800×480 ở chế độ Kiosk.

### Bước 3: Cài Mushroom & nạp giao diện 800×480
1. Truy cập `http://<IP-cua-Pi>:8123` trên trình duyệt máy tính để thiết lập tài khoản Home Assistant ban đầu.
2. Cài **HACS** → vào **Frontend** → tải **Mushroom** (`piitaya/lovelace-mushroom`) và reload trình duyệt.
3. Vào **Settings → Dashboards → Add Dashboard** (ví dụ `Pi Display`) → **Raw configuration editor** → dán nội dung từ [`dashboards/pi_display_800x480.yaml`](./dashboards/pi_display_800x480.yaml) vào và thay `entity` theo nhà bạn.
4. Trên Pi 3B, chạy `sudo reboot`, sau đó chạy `touchkio` (hoặc cấu hình URL `http://localhost:8123/pi-display/home`) để hiển thị cố định lên màn hình 7".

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
