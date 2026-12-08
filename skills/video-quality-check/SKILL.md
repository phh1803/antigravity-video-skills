---
name: video-quality-check
description: >-
  Runs automated technical and visual quality control on rendered MP4 videos using ffprobe, FFmpeg blackdetect,
  and a generated visual Contact Sheet grid of all scenes to catch overlapping labels, broken Vietnamese diacritics,
  or blank map tiles before delivering to the user.
---

# Video Quality Check (Kiểm định kỹ thuật & Lưới ảnh Contact Sheet)

Không bao giờ bàn giao file `.mp4` ngay sau khi render xong mà chưa chạy kiểm định thực tế.

## Các bước kiểm định bắt buộc

### 1. Kiểm tra thông số kỹ thuật (`ffprobe`)
Xác minh file thành phẩm đạt chuẩn phát trên mọi nền tảng (TikTok, Reels, YouTube, điện thoại):
- Video codec: `h264`, pixel format: `yuv420p` (bắt buộc để không bị lỗi màn hình đen trên iPhone/Zalo).
- Độ phân giải khớp `1080x1920` (9:16) hoặc `1920x1080` (16:9), đúng `30 fps`.
- Audio codec: `aac`, `44100 Hz`, không bị lệch thời lượng quá `0.3s` so với video.

### 2. Quét lỗi khung hình đen (`blackdetect`)
Chạy FFmpeg bộ lọc `blackdetect=d=0.3:pix_th=0.10` để đảm bảo không có đoạn đen bất thường do lỗi render hoặc tile chưa kịp tải.

### 3. Xuất lưới ảnh Contact Sheet (`output/contact_sheet.jpg`)
Cắt 1 khung hình đại diện ở giữa mỗi cảnh (hoặc mỗi 10 giây) và ghép thành **1 tấm lưới ảnh tổng hợp** bằng FFmpeg `tile` filter (vd: lưới `3x2` cho video 6 cảnh), sau đó **bắt buộc dùng `read_file` tự xem trực tiếp ảnh Contact Sheet** để kiểm tra 5 lỗi hay gặp:
1. Lỗi dấu tiếng Việt hoặc lỗi font chữ.
2. Chữ / ghim bản đồ bị chồng đè lên nhau.
3. Chữ bị cắt sát mép màn hình hoặc lọt xuống vùng bị che của TikTok/Reels.
4. Ô bản đồ vệ tinh bị mờ/trắng chưa kịp tải.
5. Mô hình 3D / biểu đồ đặt sai vị trí.

### 4. Báo cáo trung thực (`report/qc-report.md`)
- Ghi rõ từng tiêu chí ĐẠT / CẦN SỬA kèm mốc giây cụ thể.
- **Tuyệt đối không đánh dấu ĐẠT** cho tiêu chí nào chưa thực sự chạy kiểm tra.
- Nếu phát hiện lỗi ở cảnh cụ thể, đề xuất chạy lại đúng cảnh đó (`--only=sceneX`) rồi ghép lại trước khi bàn giao.
