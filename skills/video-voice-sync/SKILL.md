---
name: video-voice-sync
description: >-
  Generates Vietnamese AI voiceovers (Microsoft Edge Neural TTS free, offline local TTS, or user-recorded audio),
  measures exact per-scene duration via ffprobe, builds synced subtitle timings (timeline.json + SRT),
  and mixes voice with subtle background music. Use whenever generating or updating video narration and audio tracks.
---

# Video Voiceover & Subtitle Sync

Skill này tách biệt hoàn toàn lớp âm thanh qua `config/voice.json` để người dùng có thể đổi giọng đọc bất kỳ lúc nào mà không cần sửa phần dựng hình.

## 1. Cấu hình tập trung (`config/voice.json`)
Hỗ trợ 3 chế độ:
- **`edge-tts` (Mặc định, 0đ, chất lượng cao):**
  - Giọng nam trầm chuẩn tin tức/BĐS: `vi-VN-NamMinhNeural`
  - Giọng nữ truyền cảm/kể chuyện: `vi-VN-HoaiMyNeural`
- **`user-audio` (Giọng thu âm thật):** Đọc trực tiếp file `.mp3`/`.wav` người dùng đặt trong `audio/sceneX.mp3`, tự đo thời lượng thật và khớp hình theo giọng.
- **`local-tts` (Máy chủ TTS offline):** Gọi API cục bộ (vd: `http://127.0.0.1:8001`) nếu người dùng có chạy server giọng nhân bản tại máy.

## 2. Quy tắc & Bài học sửa lỗi thực chiến (Bắt buộc tuân thủ)
1. **Phiên bản thư viện:** Dùng `msedge-tts@2.1.1` trở lên (các bản cũ 1.x sẽ lỗi kết nối do thiếu token `Sec-MS-GEC`).
2. **Dùng `tts.toFile(tmpDir, text)`** thay vì `toStream` nối thủ công để tránh lỗi đóng sớm WebSocket.
3. **Chống nghẽn / ngắt luồng Edge TTS:**
   - **Tái sử dụng file đã tạo hợp lệ** (`size > 4000` bytes) để nếu chạy lại chỉ tạo các cảnh còn thiếu hoặc cảnh mới sửa.
   - **Retry tối đa 6 lần** với thời gian chờ tăng dần (`2200ms * attempt`) và nghỉ `1500–2000ms` giữa các cảnh.
   - Dùng `new MsEdgeTTS()` mới cho từng cảnh và gọi `tts.close()` trong `finally`/`catch`.
4. **Đường dẫn `ffprobe` / `ffmpeg` đa nền tảng (Windows & macOS):**
   - **Windows:** Kiểm tra `%LOCALAPPDATA%\Microsoft\WinGet\Links\ffprobe.exe` (và `ffmpeg.exe`) trước khi fallback sang `ffprobe` trong PATH.
   - **macOS:** Kiểm tra `/opt/homebrew/bin/ffprobe` (Apple Silicon), `/usr/local/bin/ffprobe` (Intel), rồi fallback sang `ffprobe` trong PATH. Nếu chưa cài, hướng dẫn chạy `brew install ffmpeg`.

## 3. Đầu ra bắt buộc
- `audio/scene1.mp3`, `audio/scene2.mp3`, ...
- `audio/timeline.json`: Chứa `totalDuration`, `fps`, và mảng `scenes` gồm `start`, `end`, `duration`, `audioFile`, `subtitles` (mỗi chunk chia tỉ lệ theo độ dài ký tự khớp chính xác từng cảnh).
- `audio/subtitles.srt`: Xuất kèm file phụ đề `.srt` chuẩn để có thể tải lên YouTube CC nếu cần.
- `output/_mixed_audio.m4a`: Trộn giọng đọc (đẩy âm lượng rõ nét + `alimiter`) với nhạc nền nhẹ (`-22 dB` đến `-25 dB`, fade-in 1.5s, fade-out 2s) để giọng đọc luôn nổi bật.
