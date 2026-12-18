# Quy trình Lễ tân Check-in/out nhanh và kịch bản Upsell nâng hạng phòng

> **Nhóm chuyên môn:** F&B, Nhà hàng, Khách sạn & Du lịch | **Kho độc lập:** `vbc-official/fnb-front-desk-checkin-upsell` | **Giấy phép:** MIT

Chuẩn hóa quy trình đón tiếp, làm thủ tục Check-in dưới 3 phút, thu tiền/đặt cọc an toàn và Check-out mượt mà tại quầy Lễ tân, kết hợp kịch bản Upsell nâng hạng phòng và bán dịch vụ gia tăng (Early Check-in, Late Check-out, Tour, F&B) để tăng doanh thu tại quầy.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy trình Lễ tân Check-in/out nhanh và kịch bản Upsell nâng hạng phòng** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Đào tạo nhân viên Lễ tân (Front Office) mới hoặc chuẩn hóa trải nghiệm điểm chạm đầu tiên và cuối cùng tại khách sạn/homestay.
- Khách hàng phàn nàn thủ tục nhận/trả phòng rườm rà, chờ đợi lâu vào khung giờ cao điểm 14h00 hoặc 12h00.
- Muốn biến quầy Lễ tân từ bộ phận thuần hành chính thành kênh bán hàng trực tiếp giúp tăng thêm 5-10% doanh thu phòng và dịch vụ phụ trợ.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fnb-front-desk-checkin-upsell` để thực hiện: Quy trình Lễ tân Check-in/out nhanh và kịch bản Upsell nâng hạng phòng."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy trình Lễ tân Check-in/out nhanh và kịch bản Upsell nâng hạng phòng."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy trình Lễ tân Check-in/out nhanh và kịch bản Upsell nâng hạng phòng."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Chuẩn mực nghiệp vụ Lễ tân Khách sạn (Front Office Operations SOP): Pre-arrival, Check-in, In-house, Check-out.
- Quy định về khai báo lưu trú, xuất trình CCCD/Hộ chiếu hợp lệ theo Luật Cư trú và Luật Xuất nhập cảnh.
- Quy tắc bảo mật thông tin thẻ thanh toán (PCI-DSS) và chính sách đặt cọc/bồi hoàn hư hỏng tài sản (Incidental Deposit).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Hệ thống PMS & khóa từ** | Phần mềm quản lý khách sạn đang dùng, quy trình tạo thẻ từ và phân quyền lễ tân. |
| **Cơ cấu hạng phòng & chênh lệch giá** | Danh sách các hạng phòng từ thấp đến cao và mức phí nâng hạng ưu đãi tại quầy (thường giảm 30-50% so với chênh lệch giá niêm yết). |
| **Danh mục dịch vụ bán chéo** | Phí nhận phòng sớm/trả phòng muộn, đưa đón sân bay, thuê xe máy, vé tham quan, ăn sáng hoặc gói trang trí phòng. |
| **Chính sách đặt cọc (Deposit)** | Mức tiền cọc bảo đảm phát sinh minibar/hư hỏng (hoặc giữ thẻ tín dụng/tiền mặt) áp dụng cho từng đối tượng khách. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Hệ thống PMS & khóa từ": "<Phần mềm quản lý khách sạn đang dùng, quy trình >",
  "Cơ cấu hạng phòng & chênh lệch giá": "<Danh sách các hạng phòng từ thấp đến cao và mức >",
  "Danh mục dịch vụ bán chéo": "<Phí nhận phòng sớm/trả phòng muộn, đưa đón sân b>",
  "Chính sách đặt cọc (Deposit)": "<Mức tiền cọc bảo đảm phát sinh minibar/hư hỏng (>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Chuẩn bị trước khi khách đến (Pre-arrival Preparation)
  - Rà soát toàn bộ danh sách khách đến trong ngày vào đầu ca sáng: phân phòng trước (Room Assignment) theo yêu cầu đặc biệt (tầng cao, phòng yên tĩnh, giường đôi/2 giường đơn).
  - Gửi tin nhắn chào mừng qua Zalo/WhatsApp/OTA trước 1 ngày để xác nhận giờ đến, gợi ý dịch vụ đón sân bay và thu thập trước ảnh CCCD/Hộ chiếu (Pre-registration) giúp rút ngắn thời gian tại quầy.

### Bước 2: Thực hiện quy trình Check-in nhanh chuẩn 3 phút
  - Đứng dậy chào khách bằng nụ cười và giao tiếp bằng mắt ngay khi khách bước vào sảnh, xác nhận tên và mã đặt phòng.
  - Kiểm tra giấy tờ tùy thân để khai báo lưu trú, thu phần tiền phòng còn thiếu và tiền đặt cọc phát sinh (có biên nhận rõ ràng), giao thẻ phòng kèm hướng dẫn ngắn gọn về wifi, giờ ăn sáng, lối thang máy.

### Bước 3: Kích hoạt kịch bản Upsell nâng hạng phòng và dịch vụ tại quầy
  - Kiểm tra quỹ phòng hạng cao còn trống trong ngày; nếu có phòng trống, mời khách nâng hạng bằng câu thoại nêu rõ lợi ích ('Hôm nay bên em còn trống phòng Deluxe ban công view biển, bình thường chênh 500k nhưng riêng anh/chị nhận phòng hôm nay em hỗ trợ ưu đãi chỉ 250k/đêm...').
  - Gợi ý thêm gói ăn sáng (nếu đặt phòng chưa gồm ăn sáng), dịch vụ spa, thuê xe hoặc đặt tour trong lúc khách chờ làm thẻ phòng.

### Bước 4: Xử lý yêu cầu phát sinh trong thời gian lưu trú (In-house Care)
  - Áp dụng quy tắc '15-Minute Follow-up': nhắn tin hoặc gọi hỏi thăm khách sau khi nhận phòng 15-30 phút xem phòng ốc đã ổn chưa để xử lý ngay trước khi khách bực mình viết review xấu.
  - Ghi nhận mọi yêu cầu mượn đồ, đặt xe, phản ánh của khách vào sổ giao ca (Logbook) để ca sau theo dõi liên tục.

### Bước 5: Thực hiện Check-out nhanh, hoàn cọc và xin đánh giá 5 sao
  - Phối hợp với Buồng phòng kiểm tra minibar/tình trạng phòng trong vòng 3-5 phút ngay khi khách báo trả phòng.
  - Quyết toán hóa đơn chi tiết, hoàn trả tiền đặt cọc ngay lập tức, hỏi thăm trải nghiệm chuyến đi và khéo léo mời khách quét mã QR đánh giá trên Google Maps/OTA nếu khách hài lòng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Mục tiêu thời gian chuẩn: Check-in <= 3 phút (đối với khách đã đặt trước); Check-out <= 5 phút.
- Định giá Upsell tại quầy hiệu quả: Phí nâng hạng ưu đãi = 40% đến 60% mức chênh lệch giá niêm yết giữa hai hạng phòng (vì phòng cao cấp bỏ trống có chi phí cơ hội bằng 0).
- Tỷ lệ chuyển đổi Upsell mục tiêu tại quầy Lễ tân: 10% - 15% tổng số lượt khách check-in phòng tiêu chuẩn.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Thu hộ tiền phòng hoặc giữ lại bản gốc CCCD/Hộ chiếu của khách trái quy định (chỉ được chụp/quét thông tin để khai báo lưu trú rồi trả lại giấy tờ gốc ngay cho khách).
- [!] Lễ tân mời nâng hạng phòng một cách máy móc bằng giá niêm yết đắt đỏ hoặc mời vào lúc khách đang mệt mỏi xếp hàng dài chờ check-in.
- [!] Quên kiểm tra thông tin thanh toán của các booking OTA trả trước (Virtual Card / Hotel Collect), dẫn đến thu nhầm 2 lần của khách hoặc quên thu tiền khách khi check-out.

### Checklist đầu ra bắt buộc
- [ ] Tài liệu SOP Quy trình Lễ tân 5 giai đoạn (Pre-arrival, Check-in, In-house, Check-out, Night Audit).
- [ ] Bộ kịch bản câu thoại Upsell nâng hạng phòng, bán Early Check-in / Late Check-out và dịch vụ phụ trợ.
- [ ] Chính sách hoa hồng khuyến khích (Upsell Commission) cho nhân viên Lễ tân (thường 5-10% doanh thu bán thêm).
- [ ] Mẫu tin nhắn tự động trước khi đến (Pre-arrival) và sau khi trả phòng (Post-stay Thank You & Review).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fnb-front-desk-checkin-upsell.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fnb-front-desk-checkin-upsell` (Windows) hoặc `~/.gemini/config/plugins/fnb-front-desk-checkin-upsell` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fnb-front-desk-checkin-upsell/` vào `.agents/skills/fnb-front-desk-checkin-upsell` hoặc `.claude/skills/fnb-front-desk-checkin-upsell`.

### Cấu trúc tệp trong Repository
```text
fnb-front-desk-checkin-upsell/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fnb-front-desk-checkin-upsell/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
