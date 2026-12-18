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
  "id": "225",
  "slug": "rtl-supply-chain-kpi-dashboard",
  "title": "Thiết kế bộ KPI vận hành kho và chuỗi cung ứng (OTIF, Fill Rate, DOH)",
  "description": "Xây dựng hệ thống chỉ số đo lường hiệu suất (KPI Dashboard) toàn diện cho chuỗi cung ứng bán lẻ từ Mua hàng, Kho vận đến Giao hàng chặng cuối (OTIF, Fill Rate, Inventory Turnover, DOH, Order Accuracy, Cost per Order).",
  "category": "Bán lẻ, POS, Kho vận & Chuỗi cung ứng",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Dữ liệu Mua hàng & NCC",
      "detail": "Tổng số đơn PO, ngày giao cam kết, ngày nhập thực tế, số lượng đặt và số lượng thực nhận đạt chuẩn."
    },
    {
      "field": "Dữ liệu Kho & Tồn kho",
      "detail": "Giá trị tồn kho đầu kỳ/cuối kỳ, Giá vốn hàng bán (COGS), kết quả Cycle Count và chi phí vận hành kho."
    },
    {
      "field": "Dữ liệu Đơn hàng & Vận chuyển",
      "detail": "Tổng số đơn đặt, số đơn giao đúng/đủ/đúng hạn, số đơn hoàn (RTO), chi phí đóng gói và cước vận chuyển."
    },
    {
      "field": "Mục tiêu kinh doanh",
      "detail": "Ngưỡng mục tiêu (Target) và ngưỡng cảnh báo đỏ (Red Flag) cho từng chỉ số theo ngành hàng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Lựa chọn bộ KPI cốt lõi theo 4 trụ cột SCOR",
      "actions": [
        "Trụ cột 1 - Độ tin cậy & Phục vụ (Reliability): OTIF (Giao đúng hạn & đủ lượng), Order Fill Rate (Tỷ lệ đáp ứng đơn ngay), Inventory Record Accuracy (IRA), Perfect Order Rate.",
        "Trụ cột 2 - Tốc độ phản hồi (Responsiveness): Order Cycle Time (Thời gian từ lúc đặt đến lúc xuất kho), Dock-to-Stock Time (Thời gian nhập hàng lên kệ).",
        "Trụ cột 3 - Hiệu quả vốn & Tài sản (Asset Efficiency): Vòng quay tồn kho (Inventory Turnover), Số ngày tồn kho (DOH), Tỷ lệ hàng chết (Dead Stock %).",
        "Trụ cột 4 - Chi phí & Chất lượng (Cost & Quality): Chi phí xử lý trên mỗi đơn hàng (Fulfillment Cost/Order), Tỷ lệ thất thoát (Shrinkage %), Tỷ lệ hoàn hàng (RTO %)."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa công thức tính và nguồn dữ liệu đầu vào (Data Dictionary)",
      "actions": [
        "Định nghĩa chính xác công thức toán học, đơn vị tính, tần suất cập nhật (hàng ngày/tuần/tháng) và người chịu trách nhiệm (KPI Owner) cho từng chỉ số.",
        "Thống nhất nguồn trích xuất dữ liệu duy nhất từ POS/WMS/ERP để tránh tình trạng mỗi phòng ban báo cáo một con số khác nhau."
      ]
    },
    {
      "stepTitle": "Thiết kế cấu trúc Dashboard trực quan (Executive -> Operational)",
      "actions": [
        "Tầng Tổng quan (Executive View): Hiển thị 6-8 thẻ KPI chính (Scorecards) kèm so sánh với Mục tiêu (Target) và Kỳ trước (MoM/YoY) bằng đèn tín hiệu Xanh/Vàng/Đỏ.",
        "Tầng Chi tiết (Drill-down): Cho phép lọc theo Kho/Chi nhánh, Ngành hàng, Nhà cung cấp hoặc Đơn vị vận chuyển để tìm ra điểm nghẽn cụ thể."
      ]
    },
    {
      "stepTitle": "Thiết lập ngưỡng cảnh báo và quy trình họp điều hành (S&OP)",
      "actions": [
        "Cài đặt ngưỡng cảnh báo đỏ (ví dụ: IRA < 98%, Fill Rate < 95%, DOH > 60 ngày, RTO > 12%) để tự động tô sáng trên Dashboard.",
        "Đưa Dashboard vào cuộc họp giao ban vận hành hàng tuần và họp S&OP hàng tháng để phân tích nguyên nhân và giao việc khắc phục."
      ]
    },
    {
      "stepTitle": "Cân bằng KPI giữa các bộ phận tránh tối ưu cục bộ",
      "actions": [
        "Gắn cặp KPI đối trọng để các phòng ban không chạy theo một chỉ số gây hại cho chỉ số khác (ví dụ: Mua hàng vừa phải giữ Fill Rate >= 96% vừa phải giữ DOH <= 45 ngày; Kho vận vừa phải đảm bảo tốc độ xuất nhanh vừa giữ Perfect Order >= 99%).",
        "Định kỳ hàng quý rà soát lại trọng số và mức mục tiêu (Target) của bộ KPI khi quy mô đơn hàng hoặc cơ cấu kênh bán thay đổi."
      ]
    }
  ],
  "rules": [
    "Vòng quay tồn kho (Inventory Turnover) = Giá vốn hàng bán trong kỳ (COGS) / Giá trị tồn kho bình quân trong kỳ. (Lưu ý: Hàng tiêu dùng nhanh/thời trang mục tiêu thường 6-12 vòng/năm).",
    "Số ngày tồn kho (Days on Hand - DOH) = (Giá trị tồn kho bình quân / Giá vốn hàng bán trong kỳ) * Số ngày trong kỳ (ví dụ 365 ngày cho cả năm).",
    "Tỷ lệ Đơn hàng Hoàn hảo (Perfect Order Rate) = % Đơn đúng hạn * % Đơn đủ hàng * % Đơn không hư hỏng * % Đơn đúng chứng từ/hóa đơn."
  ],
  "pitfalls": [
    "Nhồi nhét quá nhiều chỉ số (30-40 KPI) lên cùng một màn hình khiến ban lãnh đạo bị ngợp và không biết cần tập trung vào đâu.",
    "Chỉ đặt KPI giảm tồn kho (DOH thấp) cho Mua hàng mà không kèm KPI Fill Rate dẫn đến mua ít đi để làm đẹp số liệu nhưng lại gây đứt hàng mất doanh thu.",
    "Không chuẩn hóa cách tính (ví dụ một bên tính tồn kho theo Giá bán lẻ, một bên tính theo Giá vốn) làm chỉ số DOH bị sai lệch hoàn toàn."
  ],
  "checklist": [
    "Từ điển dữ liệu KPI (KPI Data Dictionary) chuẩn hóa công thức, nguồn dữ liệu, tần suất và KPI Owner.",
    "Bản thiết kế Wireframe / Mẫu Excel hoặc Power BI Dashboard Chuỗi cung ứng 4 trụ cột.",
    "Bảng quy định ngưỡng Mục tiêu (Target) và Ngưỡng cảnh báo đỏ (Threshold) theo ngành hàng.",
    "Quy trình họp S&OP / Giao ban vận hành định kỳ sử dụng bộ Dashboard."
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
