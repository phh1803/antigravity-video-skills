---
name: video-studio-producer
description: >-
  Master orchestrator for producing complete, high-quality videos (9:16 TikTok/Reels/Shorts or 16:9 YouTube)
  across any topic: 3D real estate maps, economic/data analysis, 2D explainers, travel/geography, and storytelling.
  Use this skill whenever the user asks to create a video, produce a YouTube/TikTok video, or run the full video pipeline.
---

# Video Studio Producer (Đạo diễn điều phối)

Skill này điều phối toàn bộ dây chuyền sản xuất video tự động từ ý tưởng đến file `.mp4` hoàn chỉnh, áp dụng được cho **mọi chủ đề** (bất động sản bản đồ 3D, phân tích kinh tế/biểu đồ, giải thích kiến thức 2D, du lịch, review...).

## Bộ 5 Skill phối hợp

1. **`video-studio-producer`** *(skill này)* — Tiếp nhận yêu cầu, tạo thư mục dự án sạch, điều phối quy trình.
2. **`video-research-script`** — Nghiên cứu nguồn chính thức, phân tích phong cách mẫu (nếu có), xuất `storyboard.json` & `styleguide.json`.
3. **`video-voice-sync`** — Tạo giọng đọc AI tiếng Việt (hoặc ghép giọng thu âm thật), đo thời lượng chính xác, xuất `audio/timeline.json` & phụ đề.
4. **`video-scene-render`** — Dựng hình (bản đồ 3D MapLibre, biểu đồ SVG, explainer 2D, hoặc Remotion) và **render tách từng cảnh** rồi ghép bằng FFmpeg.
5. **`video-quality-check`** — Kiểm định `ffprobe`, quét khung hình đen, xuất lưới ảnh **Contact Sheet** để rà mắt lỗi trước khi bàn giao.

## Quy trình thực hiện (5 bước)

### Bước 1: Chốt nhanh yêu cầu (không tự đoán)
Hỏi người dùng tối đa 3–4 câu ngắn gọn (dùng lựa chọn trắc nghiệm nếu tiện):
- **Khung hình:** Dọc `9:16` (1080×1920 — TikTok/Reels/Shorts) hay Ngang `16:9` (1920×1080 — YouTube).
- **Thời lượng mục tiêu:** Ngắn `30–40s`, Trung bình `~60s`, hay Dài `3–10 phút`.
- **Thể loại hình ảnh:** Bản đồ vệ tinh 3D (`3d-map`), Biểu đồ/Phân tích (`chart-svg`), Giải thích 2D (`explainer-2d`), hoặc Kể chuyện/Slide kết hợp.
- **Âm thanh:** Giọng AI nam/nữ tiếng Việt, giọng thu âm thật của người dùng, hay chỉ nhạc nền + phụ đề.

### Bước 2: Tạo thư mục dự án sạch
Luôn tạo thư mục riêng theo cấu trúc chuẩn (không để file rời rạc ngoài Desktop):
```text
Antigravity-Video/<ten-du-an>/
├── config/voice.json
├── research/sources.md
├── styleguide.json
├── storyboard.json
├── audio/
├── scene/
├── scripts/
├── output/
│   ├── scenes/
│   └── final.mp4
└── report/qc-report.md
```

### Bước 3: Nghiên cứu & Lập Storyboard
Kích hoạt **`video-research-script`** để xác minh số liệu/tọa độ thật và xuất `storyboard.json` + `styleguide.json`.

### Bước 4: Giọng đọc & Dựng hình
1. Kích hoạt **`video-voice-sync`** để tạo âm thanh từng cảnh và `audio/timeline.json`.
2. Kích hoạt **`video-scene-render`** để render tách từng cảnh (`output/scenes/sceneX.mp4`) và ghép thành `output/final.mp4`.

### Bước 5: Kiểm định & Bàn giao
Kích hoạt **`video-quality-check`** để chạy kiểm tra kỹ thuật + xem lưới ảnh `contact_sheet.jpg`. Nếu phát hiện lỗi ở cảnh nào (vd: chữ chồng nhau, mất dấu tiếng Việt, lệch tọa độ), chỉ sửa và render lại đúng cảnh đó rồi ghép lại.

## Lưu ý môi trường đa nền tảng (Windows & macOS)
- **Windows:** Dùng `npm.cmd` thay cho `npm` trong PowerShell để tránh lỗi ExecutionPolicy của `npm.ps1`; kiểm tra `ffmpeg`/`ffprobe` ở cả PATH và `%LOCALAPPDATA%\Microsoft\WinGet\Links\`.
- **macOS:** Dùng `npm` bình thường; kiểm tra `ffmpeg`/`ffprobe` ở `/opt/homebrew/bin/` (Apple Silicon) hoặc `/usr/local/bin/` (Intel), nếu thiếu thì cài qua `brew install node ffmpeg`.
- Không tự ý đánh dấu hoàn thành nếu chưa kiểm tra ảnh thực tế từ file `.mp4` thành phẩm.
