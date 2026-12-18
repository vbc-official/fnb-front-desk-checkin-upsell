import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "315",
  "slug": "fnb-front-desk-checkin-upsell",
  "title": "Quy trình Lễ tân Check-in/out nhanh và kịch bản Upsell nâng hạng phòng",
  "description": "Chuẩn hóa quy trình đón tiếp, làm thủ tục Check-in dưới 3 phút, thu tiền/đặt cọc an toàn và Check-out mượt mà tại quầy Lễ tân, kết hợp kịch bản Upsell nâng hạng phòng và bán dịch vụ gia tăng (Early Check-in, Late Check-out, Tour, F&B) để tăng doanh thu tại quầy.",
  "category": "F&B, Nhà hàng, Khách sạn & Du lịch",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Hệ thống PMS & khóa từ",
      "detail": "Phần mềm quản lý khách sạn đang dùng, quy trình tạo thẻ từ và phân quyền lễ tân."
    },
    {
      "field": "Cơ cấu hạng phòng & chênh lệch giá",
      "detail": "Danh sách các hạng phòng từ thấp đến cao và mức phí nâng hạng ưu đãi tại quầy (thường giảm 30-50% so với chênh lệch giá niêm yết)."
    },
    {
      "field": "Danh mục dịch vụ bán chéo",
      "detail": "Phí nhận phòng sớm/trả phòng muộn, đưa đón sân bay, thuê xe máy, vé tham quan, ăn sáng hoặc gói trang trí phòng."
    },
    {
      "field": "Chính sách đặt cọc (Deposit)",
      "detail": "Mức tiền cọc bảo đảm phát sinh minibar/hư hỏng (hoặc giữ thẻ tín dụng/tiền mặt) áp dụng cho từng đối tượng khách."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chuẩn bị trước khi khách đến (Pre-arrival Preparation)",
      "actions": [
        "Rà soát toàn bộ danh sách khách đến trong ngày vào đầu ca sáng: phân phòng trước (Room Assignment) theo yêu cầu đặc biệt (tầng cao, phòng yên tĩnh, giường đôi/2 giường đơn).",
        "Gửi tin nhắn chào mừng qua Zalo/WhatsApp/OTA trước 1 ngày để xác nhận giờ đến, gợi ý dịch vụ đón sân bay và thu thập trước ảnh CCCD/Hộ chiếu (Pre-registration) giúp rút ngắn thời gian tại quầy."
      ]
    },
    {
      "stepTitle": "Thực hiện quy trình Check-in nhanh chuẩn 3 phút",
      "actions": [
        "Đứng dậy chào khách bằng nụ cười và giao tiếp bằng mắt ngay khi khách bước vào sảnh, xác nhận tên và mã đặt phòng.",
        "Kiểm tra giấy tờ tùy thân để khai báo lưu trú, thu phần tiền phòng còn thiếu và tiền đặt cọc phát sinh (có biên nhận rõ ràng), giao thẻ phòng kèm hướng dẫn ngắn gọn về wifi, giờ ăn sáng, lối thang máy."
      ]
    },
    {
      "stepTitle": "Kích hoạt kịch bản Upsell nâng hạng phòng và dịch vụ tại quầy",
      "actions": [
        "Kiểm tra quỹ phòng hạng cao còn trống trong ngày; nếu có phòng trống, mời khách nâng hạng bằng câu thoại nêu rõ lợi ích ('Hôm nay bên em còn trống phòng Deluxe ban công view biển, bình thường chênh 500k nhưng riêng anh/chị nhận phòng hôm nay em hỗ trợ ưu đãi chỉ 250k/đêm...').",
        "Gợi ý thêm gói ăn sáng (nếu đặt phòng chưa gồm ăn sáng), dịch vụ spa, thuê xe hoặc đặt tour trong lúc khách chờ làm thẻ phòng."
      ]
    },
    {
      "stepTitle": "Xử lý yêu cầu phát sinh trong thời gian lưu trú (In-house Care)",
      "actions": [
        "Áp dụng quy tắc '15-Minute Follow-up': nhắn tin hoặc gọi hỏi thăm khách sau khi nhận phòng 15-30 phút xem phòng ốc đã ổn chưa để xử lý ngay trước khi khách bực mình viết review xấu.",
        "Ghi nhận mọi yêu cầu mượn đồ, đặt xe, phản ánh của khách vào sổ giao ca (Logbook) để ca sau theo dõi liên tục."
      ]
    },
    {
      "stepTitle": "Thực hiện Check-out nhanh, hoàn cọc và xin đánh giá 5 sao",
      "actions": [
        "Phối hợp với Buồng phòng kiểm tra minibar/tình trạng phòng trong vòng 3-5 phút ngay khi khách báo trả phòng.",
        "Quyết toán hóa đơn chi tiết, hoàn trả tiền đặt cọc ngay lập tức, hỏi thăm trải nghiệm chuyến đi và khéo léo mời khách quét mã QR đánh giá trên Google Maps/OTA nếu khách hài lòng."
      ]
    }
  ],
  "rules": [
    "Mục tiêu thời gian chuẩn: Check-in <= 3 phút (đối với khách đã đặt trước); Check-out <= 5 phút.",
    "Định giá Upsell tại quầy hiệu quả: Phí nâng hạng ưu đãi = 40% đến 60% mức chênh lệch giá niêm yết giữa hai hạng phòng (vì phòng cao cấp bỏ trống có chi phí cơ hội bằng 0).",
    "Tỷ lệ chuyển đổi Upsell mục tiêu tại quầy Lễ tân: 10% - 15% tổng số lượt khách check-in phòng tiêu chuẩn."
  ],
  "pitfalls": [
    "Thu hộ tiền phòng hoặc giữ lại bản gốc CCCD/Hộ chiếu của khách trái quy định (chỉ được chụp/quét thông tin để khai báo lưu trú rồi trả lại giấy tờ gốc ngay cho khách).",
    "Lễ tân mời nâng hạng phòng một cách máy móc bằng giá niêm yết đắt đỏ hoặc mời vào lúc khách đang mệt mỏi xếp hàng dài chờ check-in.",
    "Quên kiểm tra thông tin thanh toán của các booking OTA trả trước (Virtual Card / Hotel Collect), dẫn đến thu nhầm 2 lần của khách hoặc quên thu tiền khách khi check-out."
  ],
  "checklist": [
    "Tài liệu SOP Quy trình Lễ tân 5 giai đoạn (Pre-arrival, Check-in, In-house, Check-out, Night Audit).",
    "Bộ kịch bản câu thoại Upsell nâng hạng phòng, bán Early Check-in / Late Check-out và dịch vụ phụ trợ.",
    "Chính sách hoa hồng khuyến khích (Upsell Commission) cho nhân viên Lễ tân (thường 5-10% doanh thu bán thêm).",
    "Mẫu tin nhắn tự động trước khi đến (Pre-arrival) và sau khi trả phòng (Post-stay Thank You & Review)."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
