# Pi Assistant

Hệ thống điều khiển nhà thông minh (**Home Assistant Dashboard / Kiosk**) tối ưu cho phần cứng cấu hình thấp: **Raspberry Pi 3 Model B** và màn hình cảm ứng **Raspberry Pi Official 7" Touch Display v1.1 (800×480)**.

Mục tiêu của dự án là xây dựng giao diện **dễ chỉnh sửa**, **phản hồi mượt mà**, không bị tràn RAM hay giật lag trên Pi 3B (1GB RAM).

---

## Phần cứng mục tiêu

| Thành phần | Thông số chính | Lưu ý tối ưu |
|---|---|---|
| **SBC** | Raspberry Pi 3 Model B (Quad-core ARM Cortex-A53, 1GB RAM) | Ưu tiên chạy Kiosk Client (Raspberry Pi OS Lite), tránh chạy chung HA Server + Browser trên cùng 1 máy nếu có thể |
| **Màn hình** | Raspberry Pi Display v1.1 (7-inch DSI Touchscreen, **800×480**) | Thiết kế bố cục 2–3 cột, nút bấm lớn, hỗ trợ tắt/giảm sáng đèn nền chống lưu ảnh (burn-in) |

---

## Kiến trúc khuyến nghị

```text
[ Home Assistant Server ]  <--- WebSocket / HTTP --->  [ Raspberry Pi 3B + Display v1.1 ]
(Mini PC / VM / Pi 4-5)                                (Raspberry Pi OS Lite + Kiosk UI)
```

> **Lưu ý:** Pi 3B chỉ có 1GB RAM. Nếu vừa chạy Home Assistant OS vừa mở trình duyệt hiển thị trên cùng một thiết bị sẽ rất dễ gặp tình trạng đầy RAM (OOM) và giật lag. Khuyến nghị dùng Pi 3B làm màn hình Kiosk chuyên dụng.

---

## Tham khảo các dự án Dashboard & Kiosk tối ưu (Open Source)

### 1. Giao diện Dashboard nhẹ & dễ chỉnh sửa

| Dự án | Công nghệ | Cách chỉnh sửa | Độ mượt trên Pi 3B |
|---|---|---|---|
| **[ha-fusion](https://github.com/matt8707/ha-fusion)** / [knowald/addon-ha-fusion](https://github.com/knowald/addon-ha-fusion) | SvelteKit | Kéo-thả trực quan (Drag & Drop) | Tốt |
| **[Mushroom Cards](https://github.com/piitaya/lovelace-mushroom)** | Lovelace UI | Visual Editor có sẵn trong Home Assistant | Khá tốt (nhẹ nhất trong Lovelace) |
| **[TileBoard](https://github.com/resoai/TileBoard)** / [CrilleBaba/TileBoard](https://github.com/CrilleBaba/TileBoard) | Vanilla JS + WebSocket | Sửa trực tiếp 1 file `config.js` | **Rất mượt** |
| **[HA-LightDash](https://github.com/richkershaw/HA-LightDash)** | HTML/CSS tối giản | Cấu hình đơn giản qua Add-on | **Rất mượt** |
| **[ha-vue-kiosk](https://github.com/exSnake/ha-vue-kiosk)** | Vue 3 thuần | Panel tích hợp sẵn, không cần build | **Rất mượt** |

### 2. Kiosk Runtime cho Raspberry Pi 3B + Màn hình 7" 800×480

* **[chrisuthe/hearth](https://github.com/chrisuthe/hearth)** — Client viết bằng **Flutter** chạy trực tiếp qua `flutter-pi` (không cần X11/Wayland hay Chromium), cho độ mượt đồ họa và cảm ứng cao nhất trên Pi 3B.
* **[leukipp/touchkio](https://github.com/leukipp/touchkio)** — Ứng dụng Kiosk đóng gói `.deb` cho Raspberry Pi OS, tự xử lý scale trên màn hình 800×480, giữ đăng nhập và đẩy thông số thiết bị + điều khiển độ sáng về Home Assistant qua MQTT.
* **[HankB/Home-Assistant_kiosk](https://github.com/HankB/Home-Assistant_kiosk)** & **[geerlingguy/pi-kiosk](https://github.com/geerlingguy/pi-kiosk)** — Cấu hình Raspberry Pi OS Lite + Chromium Kiosk tối giản, kèm script tắt đèn nền màn hình tiết kiệm điện và chống burn-in.

---

## Checklist tối ưu hiệu năng cho Pi 3B (800×480)

1. **Hệ điều hành:** Dùng **Raspberry Pi OS Lite** (không cài Desktop Environment đầy đủ) để tiết kiệm tối đa RAM.
2. **Quản lý RAM:** Bật **ZRAM** (nén RAM) để hạn chế crash trình duyệt khi tải dashboard.
3. **Giao diện (UI/CSS):**
   * Tạo một View riêng cho màn hình 7" (800×480), giới hạn 2–3 cột, tránh nhồi nhét nhiều biểu đồ lịch sử (history graph) cùng lúc.
   * Tắt các hiệu ứng `backdrop-filter: blur(...)` và animation phức tạp vì GPU VideoCore IV trên Pi 3B xử lý rất chậm.
4. **Bảo vệ màn hình v1.1:** Tự động giảm độ sáng hoặc tắt đèn nền màn hình theo lịch (ban đêm) hoặc qua cảm biến chuyển động/hiện diện.

---

## Giấy phép (License)

Dự án được phát hành theo giấy phép [Apache License 2.0](./LICENSE).
