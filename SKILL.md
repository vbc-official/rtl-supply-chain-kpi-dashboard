---
name: rtl-supply-chain-kpi-dashboard
description: >-
  Kích hoạt khi: Ban lãnh đạo thiếu bức tranh tổng thể về sức khỏe chuỗi cung ứng, chỉ nhìn thấy vấn đề khi đã đứt hàng hoặc thiếu tiền mặt. Xây dựng hệ thống chỉ số đo lường hiệu suất (KPI Dashboard) toàn diện cho chuỗi cung ứng bán lẻ từ Mua hàng, Kho vận đến Giao hàng chặng cuối (OTIF, Fill Rate, Inventory Turnover, DOH, Order Accuracy, Cost per Order). Đầu ra: Từ điển dữ liệu KPI (KPI Data Dictionary) chuẩn hóa công thức, nguồn dữ liệu, tần suất và KPI Owner.
---

# Thiết kế bộ KPI vận hành kho và chuỗi cung ứng (OTIF, Fill Rate, DOH)

> **Nhóm chuyên môn:** Bán lẻ, POS, Kho vận & Chuỗi cung ứng | **Repository:** `vbc-official/rtl-supply-chain-kpi-dashboard`

## 1. Khi nào kích hoạt
- Ban lãnh đạo thiếu bức tranh tổng thể về sức khỏe chuỗi cung ứng, chỉ nhìn thấy vấn đề khi đã đứt hàng hoặc thiếu tiền mặt.
- Các bộ phận Mua hàng, Kho vận và Bán hàng đổ lỗi cho nhau vì không có bộ chỉ số đo lường thống nhất và minh bạch.
- Cần thiết kế Dashboard báo cáo tuần/tháng trên Excel, Power BI hoặc Looker Studio để ra quyết định nhanh.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Mô hình tham chiếu hoạt động chuỗi cung ứng SCOR (5 thuộc tính hiệu suất: Reliability, Responsiveness, Agility, Cost, Asset Management Efficiency).
- Chuẩn mực phân tích hiệu quả sử dụng vốn lưu động và vòng quay hàng tồn kho trong quản trị tài chính bán lẻ.
- Nguyên tắc thiết kế KPI SMART (Specific - Measurable - Achievable - Relevant - Time-bound) và cân bằng giữa Tốc độ - Chất lượng - Chi phí.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Dữ liệu Mua hàng & NCC** | Tổng số đơn PO, ngày giao cam kết, ngày nhập thực tế, số lượng đặt và số lượng thực nhận đạt chuẩn. |
| **Dữ liệu Kho & Tồn kho** | Giá trị tồn kho đầu kỳ/cuối kỳ, Giá vốn hàng bán (COGS), kết quả Cycle Count và chi phí vận hành kho. |
| **Dữ liệu Đơn hàng & Vận chuyển** | Tổng số đơn đặt, số đơn giao đúng/đủ/đúng hạn, số đơn hoàn (RTO), chi phí đóng gói và cước vận chuyển. |
| **Mục tiêu kinh doanh** | Ngưỡng mục tiêu (Target) và ngưỡng cảnh báo đỏ (Red Flag) cho từng chỉ số theo ngành hàng. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Lựa chọn bộ KPI cốt lõi theo 4 trụ cột SCOR
  - Trụ cột 1 - Độ tin cậy & Phục vụ (Reliability): OTIF (Giao đúng hạn & đủ lượng), Order Fill Rate (Tỷ lệ đáp ứng đơn ngay), Inventory Record Accuracy (IRA), Perfect Order Rate.
  - Trụ cột 2 - Tốc độ phản hồi (Responsiveness): Order Cycle Time (Thời gian từ lúc đặt đến lúc xuất kho), Dock-to-Stock Time (Thời gian nhập hàng lên kệ).
  - Trụ cột 3 - Hiệu quả vốn & Tài sản (Asset Efficiency): Vòng quay tồn kho (Inventory Turnover), Số ngày tồn kho (DOH), Tỷ lệ hàng chết (Dead Stock %).
  - Trụ cột 4 - Chi phí & Chất lượng (Cost & Quality): Chi phí xử lý trên mỗi đơn hàng (Fulfillment Cost/Order), Tỷ lệ thất thoát (Shrinkage %), Tỷ lệ hoàn hàng (RTO %).

### Bước 2: Chuẩn hóa công thức tính và nguồn dữ liệu đầu vào (Data Dictionary)
  - Định nghĩa chính xác công thức toán học, đơn vị tính, tần suất cập nhật (hàng ngày/tuần/tháng) và người chịu trách nhiệm (KPI Owner) cho từng chỉ số.
  - Thống nhất nguồn trích xuất dữ liệu duy nhất từ POS/WMS/ERP để tránh tình trạng mỗi phòng ban báo cáo một con số khác nhau.

### Bước 3: Thiết kế cấu trúc Dashboard trực quan (Executive -> Operational)
  - Tầng Tổng quan (Executive View): Hiển thị 6-8 thẻ KPI chính (Scorecards) kèm so sánh với Mục tiêu (Target) và Kỳ trước (MoM/YoY) bằng đèn tín hiệu Xanh/Vàng/Đỏ.
  - Tầng Chi tiết (Drill-down): Cho phép lọc theo Kho/Chi nhánh, Ngành hàng, Nhà cung cấp hoặc Đơn vị vận chuyển để tìm ra điểm nghẽn cụ thể.

### Bước 4: Thiết lập ngưỡng cảnh báo và quy trình họp điều hành (S&OP)
  - Cài đặt ngưỡng cảnh báo đỏ (ví dụ: IRA < 98%, Fill Rate < 95%, DOH > 60 ngày, RTO > 12%) để tự động tô sáng trên Dashboard.
  - Đưa Dashboard vào cuộc họp giao ban vận hành hàng tuần và họp S&OP hàng tháng để phân tích nguyên nhân và giao việc khắc phục.

### Bước 5: Cân bằng KPI giữa các bộ phận tránh tối ưu cục bộ
  - Gắn cặp KPI đối trọng để các phòng ban không chạy theo một chỉ số gây hại cho chỉ số khác (ví dụ: Mua hàng vừa phải giữ Fill Rate >= 96% vừa phải giữ DOH <= 45 ngày; Kho vận vừa phải đảm bảo tốc độ xuất nhanh vừa giữ Perfect Order >= 99%).
  - Định kỳ hàng quý rà soát lại trọng số và mức mục tiêu (Target) của bộ KPI khi quy mô đơn hàng hoặc cơ cấu kênh bán thay đổi.

## 5. Công thức & Quy tắc kiểm soát
- Vòng quay tồn kho (Inventory Turnover) = Giá vốn hàng bán trong kỳ (COGS) / Giá trị tồn kho bình quân trong kỳ. (Lưu ý: Hàng tiêu dùng nhanh/thời trang mục tiêu thường 6-12 vòng/năm).
- Số ngày tồn kho (Days on Hand - DOH) = (Giá trị tồn kho bình quân / Giá vốn hàng bán trong kỳ) * Số ngày trong kỳ (ví dụ 365 ngày cho cả năm).
- Tỷ lệ Đơn hàng Hoàn hảo (Perfect Order Rate) = % Đơn đúng hạn * % Đơn đủ hàng * % Đơn không hư hỏng * % Đơn đúng chứng từ/hóa đơn.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Nhồi nhét quá nhiều chỉ số (30-40 KPI) lên cùng một màn hình khiến ban lãnh đạo bị ngợp và không biết cần tập trung vào đâu.
- [!] Chỉ đặt KPI giảm tồn kho (DOH thấp) cho Mua hàng mà không kèm KPI Fill Rate dẫn đến mua ít đi để làm đẹp số liệu nhưng lại gây đứt hàng mất doanh thu.
- [!] Không chuẩn hóa cách tính (ví dụ một bên tính tồn kho theo Giá bán lẻ, một bên tính theo Giá vốn) làm chỉ số DOH bị sai lệch hoàn toàn.

### Checklist đầu ra bắt buộc
- [ ] Từ điển dữ liệu KPI (KPI Data Dictionary) chuẩn hóa công thức, nguồn dữ liệu, tần suất và KPI Owner.
- [ ] Bản thiết kế Wireframe / Mẫu Excel hoặc Power BI Dashboard Chuỗi cung ứng 4 trụ cột.
- [ ] Bảng quy định ngưỡng Mục tiêu (Target) và Ngưỡng cảnh báo đỏ (Threshold) theo ngành hàng.
- [ ] Quy trình họp S&OP / Giao ban vận hành định kỳ sử dụng bộ Dashboard.
