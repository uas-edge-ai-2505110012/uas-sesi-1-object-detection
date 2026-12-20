# Arsitektur & Keamanan Sistem

Proyek ini membangun sistem Hybrid Cloud-Edge untuk deteksi objek menggunakan NVIDIA Jetson AGX Xavier sebagai Edge AI Cluster dan Microsoft Azure sebagai Public Dashboard & Security Gateway.

## Komponen Arsitektur
- **Edge Node:** NVIDIA Jetson AGX Xavier dengan arsitektur aarch64.
- **Cloud Gateway:** Microsoft Azure VPS dengan arsitektur x86_64.
- **Edge AI:** Dua container worker (`edge-ai-1` dan `edge-ai-2`) menggunakan ONNX Runtime / OpenCV (`yolov8n.onnx`).
- **Load Balancer:** Nginx pada Jetson untuk membagi permintaan ke kedua worker.
- **Public Gateway:** Nginx pada Azure dengan HTTPS, Rate Limiting, dan HTTP Basic Auth.
- **Private Network:** Tailscale Mesh VPN untuk komunikasi Azure dan Jetson.
- **Internal Authentication:** `X-Edge-Token` untuk mengamankan komunikasi antara Azure dan worker Jetson.
- **Persistent Storage:** Shared volume untuk menyimpan riwayat deteksi dan statistik worker.

## Fitur Keamanan
- HTTPS dengan pengalihan HTTP ke HTTPS.
- Rate Limiting maksimal 2 permintaan per detik per IP.
- HTTP Basic Auth untuk halaman dan endpoint admin.
- Firewall berbasis IP pada Jetson.
- Backend tidak diekspos secara langsung ke publik.
- Container berjalan menggunakan user non-root.
