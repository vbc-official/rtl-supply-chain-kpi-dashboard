#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="225"
SKILL_SLUG="rtl-supply-chain-kpi-dashboard"
REPO_URL="https://github.com/vbc-official/rtl-supply-chain-kpi-dashboard.git"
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
  printf '  - %s: %s\n' "Dữ liệu Mua hàng & NCC" "Tổng số đơn PO, ngày giao cam kết, ngày nhập thực tế, số lượng đặt và số lượng thực nhận đạt chuẩn."
  printf '  - %s: %s\n' "Dữ liệu Kho & Tồn kho" "Giá trị tồn kho đầu kỳ/cuối kỳ, Giá vốn hàng bán (COGS), kết quả Cycle Count và chi phí vận hành kho."
  printf '  - %s: %s\n' "Dữ liệu Đơn hàng & Vận chuyển" "Tổng số đơn đặt, số đơn giao đúng/đủ/đúng hạn, số đơn hoàn (RTO), chi phí đóng gói và cước vận chuyển."
  printf '  - %s: %s\n' "Mục tiêu kinh doanh" "Ngưỡng mục tiêu (Target) và ngưỡng cảnh báo đỏ (Red Flag) cho từng chỉ số theo ngành hàng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Từ điển dữ liệu KPI (KPI Data Dictionary) chuẩn hóa công thức, nguồn dữ liệu, tần suất và KPI Owner."
  printf '%s\n' "2. [ ] Bản thiết kế Wireframe / Mẫu Excel hoặc Power BI Dashboard Chuỗi cung ứng 4 trụ cột."
  printf '%s\n' "3. [ ] Bảng quy định ngưỡng Mục tiêu (Target) và Ngưỡng cảnh báo đỏ (Threshold) theo ngành hàng."
  printf '%s\n' "4. [ ] Quy trình họp S&OP / Giao ban vận hành định kỳ sử dụng bộ Dashboard."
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
