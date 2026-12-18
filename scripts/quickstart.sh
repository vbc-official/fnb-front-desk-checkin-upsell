#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="315"
SKILL_SLUG="fnb-front-desk-checkin-upsell"
REPO_URL="https://github.com/vbc-official/fnb-front-desk-checkin-upsell.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Hệ thống PMS & khóa từ" "Phần mềm quản lý khách sạn đang dùng, quy trình tạo thẻ từ và phân quyền lễ tân."
  printf '  - %s: %s\n' "Cơ cấu hạng phòng & chênh lệch giá" "Danh sách các hạng phòng từ thấp đến cao và mức phí nâng hạng ưu đãi tại quầy (thường giảm 30-50% so với chênh lệch giá niêm yết)."
  printf '  - %s: %s\n' "Danh mục dịch vụ bán chéo" "Phí nhận phòng sớm/trả phòng muộn, đưa đón sân bay, thuê xe máy, vé tham quan, ăn sáng hoặc gói trang trí phòng."
  printf '  - %s: %s\n' "Chính sách đặt cọc (Deposit)" "Mức tiền cọc bảo đảm phát sinh minibar/hư hỏng (hoặc giữ thẻ tín dụng/tiền mặt) áp dụng cho từng đối tượng khách."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Tài liệu SOP Quy trình Lễ tân 5 giai đoạn (Pre-arrival, Check-in, In-house, Check-out, Night Audit)."
  printf '%s\n' "2. [ ] Bộ kịch bản câu thoại Upsell nâng hạng phòng, bán Early Check-in / Late Check-out và dịch vụ phụ trợ."
  printf '%s\n' "3. [ ] Chính sách hoa hồng khuyến khích (Upsell Commission) cho nhân viên Lễ tân (thường 5-10% doanh thu bán thêm)."
  printf '%s\n' "4. [ ] Mẫu tin nhắn tự động trước khi đến (Pre-arrival) và sau khi trả phòng (Post-stay Thank You & Review)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
