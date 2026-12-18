---
name: fnb-front-desk-checkin-upsell
description: >-
  Kích hoạt khi: Đào tạo nhân viên Lễ tân (Front Office) mới hoặc chuẩn hóa trải nghiệm điểm chạm đầu tiên và cuối cùng tại khách sạn/homestay. Chuẩn hóa quy trình đón tiếp, làm thủ tục Check-in dưới 3 phút, thu tiền/đặt cọc an toàn và Check-out mượt mà tại quầy Lễ tân, kết hợp kịch bản Upsell nâng hạng phòng và bán dịch vụ gia tăng (Early Check-in, Late Check-out, Tour, F&B) để tăng doanh thu tại quầy. Đầu ra: Tài liệu SOP Quy trình Lễ tân 5 giai đoạn (Pre-arrival, Check-in, In-house, Check-out, Night Audit).
---

# Quy trình Lễ tân Check-in/out nhanh và kịch bản Upsell nâng hạng phòng

> **Nhóm chuyên môn:** F&B, Nhà hàng, Khách sạn & Du lịch | **Repository:** `vbc-official/fnb-front-desk-checkin-upsell`

## 1. Khi nào kích hoạt
- Đào tạo nhân viên Lễ tân (Front Office) mới hoặc chuẩn hóa trải nghiệm điểm chạm đầu tiên và cuối cùng tại khách sạn/homestay.
- Khách hàng phàn nàn thủ tục nhận/trả phòng rườm rà, chờ đợi lâu vào khung giờ cao điểm 14h00 hoặc 12h00.
- Muốn biến quầy Lễ tân từ bộ phận thuần hành chính thành kênh bán hàng trực tiếp giúp tăng thêm 5-10% doanh thu phòng và dịch vụ phụ trợ.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Chuẩn mực nghiệp vụ Lễ tân Khách sạn (Front Office Operations SOP): Pre-arrival, Check-in, In-house, Check-out.
- Quy định về khai báo lưu trú, xuất trình CCCD/Hộ chiếu hợp lệ theo Luật Cư trú và Luật Xuất nhập cảnh.
- Quy tắc bảo mật thông tin thẻ thanh toán (PCI-DSS) và chính sách đặt cọc/bồi hoàn hư hỏng tài sản (Incidental Deposit).

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Hệ thống PMS & khóa từ** | Phần mềm quản lý khách sạn đang dùng, quy trình tạo thẻ từ và phân quyền lễ tân. |
| **Cơ cấu hạng phòng & chênh lệch giá** | Danh sách các hạng phòng từ thấp đến cao và mức phí nâng hạng ưu đãi tại quầy (thường giảm 30-50% so với chênh lệch giá niêm yết). |
| **Danh mục dịch vụ bán chéo** | Phí nhận phòng sớm/trả phòng muộn, đưa đón sân bay, thuê xe máy, vé tham quan, ăn sáng hoặc gói trang trí phòng. |
| **Chính sách đặt cọc (Deposit)** | Mức tiền cọc bảo đảm phát sinh minibar/hư hỏng (hoặc giữ thẻ tín dụng/tiền mặt) áp dụng cho từng đối tượng khách. |

## 4. Quy trình thực hiện từng bước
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

## 5. Công thức & Quy tắc kiểm soát
- Mục tiêu thời gian chuẩn: Check-in <= 3 phút (đối với khách đã đặt trước); Check-out <= 5 phút.
- Định giá Upsell tại quầy hiệu quả: Phí nâng hạng ưu đãi = 40% đến 60% mức chênh lệch giá niêm yết giữa hai hạng phòng (vì phòng cao cấp bỏ trống có chi phí cơ hội bằng 0).
- Tỷ lệ chuyển đổi Upsell mục tiêu tại quầy Lễ tân: 10% - 15% tổng số lượt khách check-in phòng tiêu chuẩn.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Thu hộ tiền phòng hoặc giữ lại bản gốc CCCD/Hộ chiếu của khách trái quy định (chỉ được chụp/quét thông tin để khai báo lưu trú rồi trả lại giấy tờ gốc ngay cho khách).
- [!] Lễ tân mời nâng hạng phòng một cách máy móc bằng giá niêm yết đắt đỏ hoặc mời vào lúc khách đang mệt mỏi xếp hàng dài chờ check-in.
- [!] Quên kiểm tra thông tin thanh toán của các booking OTA trả trước (Virtual Card / Hotel Collect), dẫn đến thu nhầm 2 lần của khách hoặc quên thu tiền khách khi check-out.

### Checklist đầu ra bắt buộc
- [ ] Tài liệu SOP Quy trình Lễ tân 5 giai đoạn (Pre-arrival, Check-in, In-house, Check-out, Night Audit).
- [ ] Bộ kịch bản câu thoại Upsell nâng hạng phòng, bán Early Check-in / Late Check-out và dịch vụ phụ trợ.
- [ ] Chính sách hoa hồng khuyến khích (Upsell Commission) cho nhân viên Lễ tân (thường 5-10% doanh thu bán thêm).
- [ ] Mẫu tin nhắn tự động trước khi đến (Pre-arrival) và sau khi trả phòng (Post-stay Thank You & Review).
