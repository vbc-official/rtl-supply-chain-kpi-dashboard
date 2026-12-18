<#
.SYNOPSIS
PowerShell runner for standalone skill repository rtl-supply-chain-kpi-dashboard.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/rtl-supply-chain-kpi-dashboard'
)

$ErrorActionPreference = 'Stop'
$SkillId = '225'
$SkillSlug = 'rtl-supply-chain-kpi-dashboard'
$RepoUrl = 'https://github.com/vbc-official/rtl-supply-chain-kpi-dashboard.git'

$RequiredInputs = @(
    @{ Field = 'Dữ liệu Mua hàng & NCC'; Detail = 'Tổng số đơn PO, ngày giao cam kết, ngày nhập thực tế, số lượng đặt và số lượng thực nhận đạt chuẩn.' },
    @{ Field = 'Dữ liệu Kho & Tồn kho'; Detail = 'Giá trị tồn kho đầu kỳ/cuối kỳ, Giá vốn hàng bán (COGS), kết quả Cycle Count và chi phí vận hành kho.' },
    @{ Field = 'Dữ liệu Đơn hàng & Vận chuyển'; Detail = 'Tổng số đơn đặt, số đơn giao đúng/đủ/đúng hạn, số đơn hoàn (RTO), chi phí đóng gói và cước vận chuyển.' },
    @{ Field = 'Mục tiêu kinh doanh'; Detail = 'Ngưỡng mục tiêu (Target) và ngưỡng cảnh báo đỏ (Red Flag) cho từng chỉ số theo ngành hàng.' }
)
$Checklist = @(
    'Từ điển dữ liệu KPI (KPI Data Dictionary) chuẩn hóa công thức, nguồn dữ liệu, tần suất và KPI Owner.',
    'Bản thiết kế Wireframe / Mẫu Excel hoặc Power BI Dashboard Chuỗi cung ứng 4 trụ cột.',
    'Bảng quy định ngưỡng Mục tiêu (Target) và Ngưỡng cảnh báo đỏ (Threshold) theo ngành hàng.',
    'Quy trình họp S&OP / Giao ban vận hành định kỳ sử dụng bộ Dashboard.'
)

$WorkflowSteps = @(
    @{ Step = 'Lựa chọn bộ KPI cốt lõi theo 4 trụ cột SCOR'; Actions = @('Trụ cột 1 - Độ tin cậy & Phục vụ (Reliability): OTIF (Giao đúng hạn & đủ lượng), Order Fill Rate (Tỷ lệ đáp ứng đơn ngay), Inventory Record Accuracy (IRA), Perfect Order Rate.', 'Trụ cột 2 - Tốc độ phản hồi (Responsiveness): Order Cycle Time (Thời gian từ lúc đặt đến lúc xuất kho), Dock-to-Stock Time (Thời gian nhập hàng lên kệ).', 'Trụ cột 3 - Hiệu quả vốn & Tài sản (Asset Efficiency): Vòng quay tồn kho (Inventory Turnover), Số ngày tồn kho (DOH), Tỷ lệ hàng chết (Dead Stock %).', 'Trụ cột 4 - Chi phí & Chất lượng (Cost & Quality): Chi phí xử lý trên mỗi đơn hàng (Fulfillment Cost/Order), Tỷ lệ thất thoát (Shrinkage %), Tỷ lệ hoàn hàng (RTO %).') },
    @{ Step = 'Chuẩn hóa công thức tính và nguồn dữ liệu đầu vào (Data Dictionary)'; Actions = @('Định nghĩa chính xác công thức toán học, đơn vị tính, tần suất cập nhật (hàng ngày/tuần/tháng) và người chịu trách nhiệm (KPI Owner) cho từng chỉ số.', 'Thống nhất nguồn trích xuất dữ liệu duy nhất từ POS/WMS/ERP để tránh tình trạng mỗi phòng ban báo cáo một con số khác nhau.') },
    @{ Step = 'Thiết kế cấu trúc Dashboard trực quan (Executive -> Operational)'; Actions = @('Tầng Tổng quan (Executive View): Hiển thị 6-8 thẻ KPI chính (Scorecards) kèm so sánh với Mục tiêu (Target) và Kỳ trước (MoM/YoY) bằng đèn tín hiệu Xanh/Vàng/Đỏ.', 'Tầng Chi tiết (Drill-down): Cho phép lọc theo Kho/Chi nhánh, Ngành hàng, Nhà cung cấp hoặc Đơn vị vận chuyển để tìm ra điểm nghẽn cụ thể.') },
    @{ Step = 'Thiết lập ngưỡng cảnh báo và quy trình họp điều hành (S&OP)'; Actions = @('Cài đặt ngưỡng cảnh báo đỏ (ví dụ: IRA < 98%, Fill Rate < 95%, DOH > 60 ngày, RTO > 12%) để tự động tô sáng trên Dashboard.', 'Đưa Dashboard vào cuộc họp giao ban vận hành hàng tuần và họp S&OP hàng tháng để phân tích nguyên nhân và giao việc khắc phục.') },
    @{ Step = 'Cân bằng KPI giữa các bộ phận tránh tối ưu cục bộ'; Actions = @('Gắn cặp KPI đối trọng để các phòng ban không chạy theo một chỉ số gây hại cho chỉ số khác (ví dụ: Mua hàng vừa phải giữ Fill Rate >= 96% vừa phải giữ DOH <= 45 ngày; Kho vận vừa phải đảm bảo tốc độ xuất nhanh vừa giữ Perfect Order >= 99%).', 'Định kỳ hàng quý rà soát lại trọng số và mức mục tiêu (Target) của bộ KPI khi quy mô đơn hàng hoặc cơ cấu kênh bán thay đổi.') }
)
$Rules = @(
    'Vòng quay tồn kho (Inventory Turnover) = Giá vốn hàng bán trong kỳ (COGS) / Giá trị tồn kho bình quân trong kỳ. (Lưu ý: Hàng tiêu dùng nhanh/thời trang mục tiêu thường 6-12 vòng/năm).',
    'Số ngày tồn kho (Days on Hand - DOH) = (Giá trị tồn kho bình quân / Giá vốn hàng bán trong kỳ) * Số ngày trong kỳ (ví dụ 365 ngày cho cả năm).',
    'Tỷ lệ Đơn hàng Hoàn hảo (Perfect Order Rate) = % Đơn đúng hạn * % Đơn đủ hàng * % Đơn không hư hỏng * % Đơn đúng chứng từ/hóa đơn.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết kế bộ KPI vận hành kho và chuỗi cung ứng (OTIF, Fill Rate, DOH)'
            Category = 'Bán lẻ, POS, Kho vận & Chuỗi cung ứng'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
