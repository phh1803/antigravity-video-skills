---
name: video-scene-render
description: >-
  Renders 9:16 (1080x1920) or 16:9 (1920x1080) videos from storyboard.json and audio/timeline.json using
  deterministic frame-by-frame capture (MapLibre GL JS 3D satellite maps, SVG/HTML motion charts, 2D explainers, or Remotion),
  rendering each scene separately for fast selective re-renders before concatenating with FFmpeg.
---

# Video Scene Renderer (Đa thể loại & Render tách từng cảnh)

Skill này dựng hình sắc nét bằng code (chi phí 0đ, chuẩn vector/WebGL) và **render tách riêng từng cảnh** để sửa lỗi cực nhanh.

## 1. Các loại cảnh hỗ trợ (chọn theo `storyboard.json`)
- **`3d-map` (Bản đồ 3D vệ tinh — BĐS, Du lịch, Địa lý, Hạ tầng):**
  - Dùng **MapLibre GL JS v4** + tile vệ tinh miễn phí Esri World Imagery (`https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}`).
  - Hỗ trợ khoanh vùng đa giác phát sáng, dựng khối 3D `fill-extrusion` trồi từ mặt đất lên, vẽ tuyến giao thông phát sáng, và ghim 3D (`map.project`).
  - **Quy tắc chống chồng ghim (bài học thực chiến):** Nếu có nhiều hơn 2 địa danh gần nhau (khoảng cách < 1 km), **KHÔNG hiển thị tất cả ghim cùng lúc ở cùng độ cao** — hãy hiện luân phiên theo nhịp lời đọc (spotlight từng điểm), hoặc đặt độ cao cột `pin-stem` so le (ngắn/trung bình/cao) để chữ không bao giờ đè lên nhau.
- **`chart-svg` / `explainer-2d` (Phân tích kinh tế, So sánh, Kiến thức 2D):**
  - Dựng hoàn toàn bằng HTML/CSS/SVG (hoặc Remotion React) với font `Be Vietnam Pro`, biểu đồ thanh/đường chuyển động mượt theo hàm `easeInOut(p)`, bảng so sánh dark-glassmorphism.

## 2. Quy chuẩn bố cục & Vùng an toàn (Safe Zone)
- **Dọc `9:16` (1080×1920 — TikTok/Reels/Shorts):**
  - Tiêu đề HUD nằm dưới top `64px`.
  - Phụ đề nằm cách đáy ít nhất `160–220px` (tránh bị che bởi nút/mô tả của TikTok & Reels), cỡ chữ `36–40px`, tương phản cao.
- **Ngang `16:9` (1920×1080 — YouTube):**
  - Thanh tiêu đề chương góc trên trái, thương hiệu góc trên phải, phụ đề căn giữa cách đáy `60–80px`.

## 3. Kỹ thuật Render tách từng cảnh (Bắt buộc cho tốc độ & dễ sửa)
1. **Dùng trình duyệt Chromium có sẵn trên máy (Windows & macOS)** qua `puppeteer-core` với cờ `--enable-webgl --ignore-gpu-blocklist`:
   - **Windows:** Tự dò `C:\Program Files\Google\Chrome\Application\chrome.exe` hoặc `C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe`.
   - **macOS:** Tự dò `/Applications/Google Chrome.app/Contents/MacOS/Google Chrome` hoặc `/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge`.
2. **Pre-warm tile bản đồ** ở giữa mỗi cảnh trước khi ghi hình để không có ô bản đồ trắng.
3. **Render từng cảnh riêng biệt** vào `output/scenes/<sceneId>.mp4` (pipe JPEG quality 93 trực tiếp vào `ffmpeg -f image2pipe` với `-c:v libx264 -crf 18 -pix_fmt yuv420p`).
   - Hỗ trợ tham số dòng lệnh `--only=scene4` để khi người dùng cần sửa Cảnh 4, chỉ mất **1–2 phút** render lại đúng Cảnh 4!
4. **Ghép siêu tốc không nén lại (`-c copy`):**
   - Tạo `output/scenes/concat.txt` liệt kê các cảnh theo thứ tự.
   - Chạy FFmpeg concat ghép video + trộn `output/_mixed_audio.m4a` với `-movflags +faststart` ra `output/<project>.mp4`.
5. **Thử nghiệm nhanh:** Với dự án mới hoặc phong cách mới, luôn chạy thử 1 cảnh ngắn hoặc chế độ test 5–10 giây trước khi render toàn bộ video dài.
