# Antigravity Video Studio Skills (Windows & macOS)

Bộ 5 **Google Antigravity Agent Skills** giúp tự động sản xuất video đa chủ đề (bản đồ bất động sản 3D, phân tích kinh tế/biểu đồ SVG, giải thích 2D, du lịch...) ở cả khung hình dọc **9:16 (TikTok / Reels / Shorts)** và ngang **16:9 (YouTube)**.

## Danh sách 5 Skills

1. **`video-studio-producer`** — Đạo diễn tổng điều phối toàn bộ quy trình 5 bước.
2. **`video-research-script`** — Nghiên cứu nguồn chính thức, xác minh tọa độ GPS, phân tích phong cách mẫu và xuất `storyboard.json` + `styleguide.json`.
3. **`video-voice-sync`** — Tạo giọng đọc AI tiếng Việt miễn phí (Edge Neural TTS) / giọng thu âm thật / TTS offline và đồng bộ phụ đề chính xác từng giây.
4. **`video-scene-render`** — Dựng hình bằng code (bản đồ 3D vệ tinh MapLibre, biểu đồ SVG, explainer 2D) và render tách riêng từng cảnh để sửa cực nhanh.
5. **`video-quality-check`** — Kiểm định `ffprobe`, quét khung hình đen và xuất lưới ảnh **Contact Sheet** soi lỗi trước khi bàn giao.

---

## Cài đặt nhanh trong 10 giây

### Trên macOS
Mở Terminal và chạy:
```bash
git clone <LINK_REPO_GITHUB_CUA_BAN>
cd antigravity-video-skills
chmod +x install-mac.sh
./install-mac.sh
```
*(Nếu máy Mac chưa có Node.js và FFmpeg, cài 1 dòng: `brew install node ffmpeg`)*

### Trên Windows (PowerShell)
```powershell
git clone <LINK_REPO_GITHUB_CUA_BAN>
cd antigravity-video-skills
.\install-windows.ps1
```
*(Nếu máy Windows chưa có FFmpeg: `winget install --id Gyan.FFmpeg -e`)*

---

## Cách dùng trong Google Antigravity
Mở cuộc trò chuyện mới và nhắn tự nhiên kèm chủ đề bất kỳ, ví dụ:
- *"Dùng bộ skill video studio làm video bản đồ 3D dọc 60s về Vinhomes Global Gate Cổ Loa"*
- *"Dùng bộ skill video studio làm video YouTube 16:9 phân tích biểu đồ giá vàng 5 năm qua"*
