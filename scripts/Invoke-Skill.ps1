<#
.SYNOPSIS
PowerShell runner for standalone skill repository fnb-front-desk-checkin-upsell.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fnb-front-desk-checkin-upsell'
)

$ErrorActionPreference = 'Stop'
$SkillId = '315'
$SkillSlug = 'fnb-front-desk-checkin-upsell'
$RepoUrl = 'https://github.com/vbc-official/fnb-front-desk-checkin-upsell.git'

$RequiredInputs = @(
    @{ Field = 'Hệ thống PMS & khóa từ'; Detail = 'Phần mềm quản lý khách sạn đang dùng, quy trình tạo thẻ từ và phân quyền lễ tân.' },
    @{ Field = 'Cơ cấu hạng phòng & chênh lệch giá'; Detail = 'Danh sách các hạng phòng từ thấp đến cao và mức phí nâng hạng ưu đãi tại quầy (thường giảm 30-50% so với chênh lệch giá niêm yết).' },
    @{ Field = 'Danh mục dịch vụ bán chéo'; Detail = 'Phí nhận phòng sớm/trả phòng muộn, đưa đón sân bay, thuê xe máy, vé tham quan, ăn sáng hoặc gói trang trí phòng.' },
    @{ Field = 'Chính sách đặt cọc (Deposit)'; Detail = 'Mức tiền cọc bảo đảm phát sinh minibar/hư hỏng (hoặc giữ thẻ tín dụng/tiền mặt) áp dụng cho từng đối tượng khách.' }
)
$Checklist = @(
    'Tài liệu SOP Quy trình Lễ tân 5 giai đoạn (Pre-arrival, Check-in, In-house, Check-out, Night Audit).',
    'Bộ kịch bản câu thoại Upsell nâng hạng phòng, bán Early Check-in / Late Check-out và dịch vụ phụ trợ.',
    'Chính sách hoa hồng khuyến khích (Upsell Commission) cho nhân viên Lễ tân (thường 5-10% doanh thu bán thêm).',
    'Mẫu tin nhắn tự động trước khi đến (Pre-arrival) và sau khi trả phòng (Post-stay Thank You & Review).'
)

$WorkflowSteps = @(
    @{ Step = 'Chuẩn bị trước khi khách đến (Pre-arrival Preparation)'; Actions = @('Rà soát toàn bộ danh sách khách đến trong ngày vào đầu ca sáng: phân phòng trước (Room Assignment) theo yêu cầu đặc biệt (tầng cao, phòng yên tĩnh, giường đôi/2 giường đơn).', 'Gửi tin nhắn chào mừng qua Zalo/WhatsApp/OTA trước 1 ngày để xác nhận giờ đến, gợi ý dịch vụ đón sân bay và thu thập trước ảnh CCCD/Hộ chiếu (Pre-registration) giúp rút ngắn thời gian tại quầy.') },
    @{ Step = 'Thực hiện quy trình Check-in nhanh chuẩn 3 phút'; Actions = @('Đứng dậy chào khách bằng nụ cười và giao tiếp bằng mắt ngay khi khách bước vào sảnh, xác nhận tên và mã đặt phòng.', 'Kiểm tra giấy tờ tùy thân để khai báo lưu trú, thu phần tiền phòng còn thiếu và tiền đặt cọc phát sinh (có biên nhận rõ ràng), giao thẻ phòng kèm hướng dẫn ngắn gọn về wifi, giờ ăn sáng, lối thang máy.') },
    @{ Step = 'Kích hoạt kịch bản Upsell nâng hạng phòng và dịch vụ tại quầy'; Actions = @('Kiểm tra quỹ phòng hạng cao còn trống trong ngày; nếu có phòng trống, mời khách nâng hạng bằng câu thoại nêu rõ lợi ích (''Hôm nay bên em còn trống phòng Deluxe ban công view biển, bình thường chênh 500k nhưng riêng anh/chị nhận phòng hôm nay em hỗ trợ ưu đãi chỉ 250k/đêm...'').', 'Gợi ý thêm gói ăn sáng (nếu đặt phòng chưa gồm ăn sáng), dịch vụ spa, thuê xe hoặc đặt tour trong lúc khách chờ làm thẻ phòng.') },
    @{ Step = 'Xử lý yêu cầu phát sinh trong thời gian lưu trú (In-house Care)'; Actions = @('Áp dụng quy tắc ''15-Minute Follow-up'': nhắn tin hoặc gọi hỏi thăm khách sau khi nhận phòng 15-30 phút xem phòng ốc đã ổn chưa để xử lý ngay trước khi khách bực mình viết review xấu.', 'Ghi nhận mọi yêu cầu mượn đồ, đặt xe, phản ánh của khách vào sổ giao ca (Logbook) để ca sau theo dõi liên tục.') },
    @{ Step = 'Thực hiện Check-out nhanh, hoàn cọc và xin đánh giá 5 sao'; Actions = @('Phối hợp với Buồng phòng kiểm tra minibar/tình trạng phòng trong vòng 3-5 phút ngay khi khách báo trả phòng.', 'Quyết toán hóa đơn chi tiết, hoàn trả tiền đặt cọc ngay lập tức, hỏi thăm trải nghiệm chuyến đi và khéo léo mời khách quét mã QR đánh giá trên Google Maps/OTA nếu khách hài lòng.') }
)
$Rules = @(
    'Mục tiêu thời gian chuẩn: Check-in <= 3 phút (đối với khách đã đặt trước); Check-out <= 5 phút.',
    'Định giá Upsell tại quầy hiệu quả: Phí nâng hạng ưu đãi = 40% đến 60% mức chênh lệch giá niêm yết giữa hai hạng phòng (vì phòng cao cấp bỏ trống có chi phí cơ hội bằng 0).',
    'Tỷ lệ chuyển đổi Upsell mục tiêu tại quầy Lễ tân: 10% - 15% tổng số lượt khách check-in phòng tiêu chuẩn.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình Lễ tân Check-in/out nhanh và kịch bản Upsell nâng hạng phòng'
            Category = 'F&B, Nhà hàng, Khách sạn & Du lịch'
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
