---
name: video-research-script
description: >-
  Researches verified facts and coordinates from real sources, analyzes reference YouTube video styles
  (structure, hook, pacing, color/typography without copying), and outputs a clean storyboard.json and styleguide.json
  with narration strictly separated from visual directions. Use before generating voiceover or rendering any video.
---

# Video Research, Style Analysis & Storyboard

Skill này đảm bảo mọi video đều có **thông tin thật đã kiểm chứng**, **nhịp kể chuyện cuốn hút** và **kịch bản chuẩn hóa** để các khâu sau chạy tự động không bị lỗi.

## 1. Nghiên cứu xác minh nguồn (`research/sources.md`)
- Tra cứu thông tin thực tế mới nhất (quy mô, số liệu, tên thương mại hiện tại, địa chỉ, mốc thời gian).
- Với chủ đề **bản đồ 3D / bất động sản / du lịch**: bắt buộc tra cứu **tọa độ GPS (kinh độ, vĩ độ) chính xác** của địa điểm trung tâm và 4–6 địa danh lân cận để ghim 3D không bị đặt sai vị trí.
- Lưu toàn bộ nguồn tham khảo + ngày tra cứu vào `research/sources.md`. **Tuyệt đối không bịa số liệu.**

## 2. Phân tích phong cách tham khảo (khi người dùng gửi video mẫu)
Học **cấu trúc**, không sao chép nội dung hay bản quyền:
1. **Hook (3–10 giây đầu):** Mở bằng câu hỏi ngược đời, con số gây chú ý hay điểm nóng.
2. **Nhịp độ hình ảnh:** Đổi góc máy / thẻ thông tin mỗi 6–12 giây để giữ người xem.
3. **Cấu trúc kể chuyện:** Hook → Bối cảnh → Phân tích 2–3 điểm đắt giá → Tổng kết & CTA.
4. **Ngôn ngữ thiết kế:** Bảng màu chủ đạo, font chữ hỗ trợ đầy đủ dấu tiếng Việt (khuyên dùng `Be Vietnam Pro` hoặc `Plus Jakarta Sans`), vị trí vùng an toàn phụ đề.
- Lưu kết quả vào `styleguide.json`.

## 3. Xuất `storyboard.json` chuẩn hóa
**Quy tắc sống còn:** Phải tách rạch ròi `narration` (lời đọc sạch 100%) khỏi ghi chú dựng hình (`visual`, `camera`) để AI đọc giọng không bị đọc nhầm lệnh kỹ thuật.

### Cấu trúc mẫu `storyboard.json`
```json
{
  "project": "ten-du-an",
  "aspectRatio": "9:16",
  "width": 1080,
  "height": 1920,
  "fps": 30,
  "scenes": [
    {
      "id": "scene1",
      "badge": "NHÃN NGẮN GỌN",
      "title": "TIÊU ĐỀ CẢNH",
      "narration": "Lời đọc tiếng Việt tự nhiên, không chứa ký hiệu kỹ thuật.",
      "subtitleChunks": [
        "Dòng phụ đề ngắn 1 (tối đa ~45 ký tự)",
        "Dòng phụ đề ngắn 2"
      ],
      "visualType": "3d-map | chart-svg | explainer-2d | comparison | outro",
      "camera": "Mô tả chuyển động góc máy hoặc hiệu ứng",
      "data": {}
    }
  ]
}
```

## Tiêu chuẩn nhịp độ lời đọc tiếng Việt
- Tốc độ đọc tự nhiên truyền cảm: **~2.5 – 2.8 từ/giây** (~150–165 từ cho video 60 giây).
- Tránh câu quá dài không có dấu phẩy; chia `subtitleChunks` thành từng ý ngắn 1–2 dòng để dễ đọc trên điện thoại.
- Trong `narration`, hạn chế lạm dụng dấu `?` / `!` liên tiếp nếu dùng Edge TTS để tránh lỗi ngắt luồng; giữ nguyên dấu `?` / `!` đẹp mắt trong `subtitleChunks`.
