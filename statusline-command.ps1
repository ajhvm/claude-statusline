# Claude Code status line: context window, session, weekly - with bar graphs
# Windows PowerShell port of statusline-command.sh

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$stdinText = [Console]::In.ReadToEnd().Trim()
$data = $null
if ($stdinText) {
    try { $data = $stdinText | ConvertFrom-Json } catch {}
}

function Make-Bar {
    param([double]$pct, [int]$width)
    $filled = [int][Math]::Round($pct * $width / 100)
    $empty = $width - $filled
    return ([string][char]0x2588 * $filled) + ([string][char]0x2591 * $empty)
}

function Time-Remaining {
    param([long]$ts)
    $now = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    $diff = $ts - $now
    if ($diff -le 0) { return "now" }
    $h = [int]($diff / 3600)
    $m = [int](($diff % 3600) / 60)
    if ($h -gt 0) { return "${h}h ${m}m" } else { return "${m}m" }
}

$parts = New-Object System.Collections.Generic.List[string]

if ($data -and $data.model -and $data.model.display_name) {
    $parts.Add($data.model.display_name)
}

if ($data -and $data.context_window -and ($null -ne $data.context_window.used_percentage)) {
    $pct = [double]$data.context_window.used_percentage
    $pctInt = [int][Math]::Round($pct)
    $bar = Make-Bar $pct 10
    $parts.Add("Ctx $bar ${pctInt}%")
}

if ($data -and $data.rate_limits -and $data.rate_limits.five_hour -and
    ($null -ne $data.rate_limits.five_hour.used_percentage)) {
    $fh = $data.rate_limits.five_hour
    $pct = [double]$fh.used_percentage
    $pctInt = [int][Math]::Round($pct)
    $bar = Make-Bar $pct 8
    $block = "5h $bar ${pctInt}%"
    if ($fh.resets_at) { $block += " ($(Time-Remaining ([long]$fh.resets_at)))" }
    $parts.Add($block)
}

if ($data -and $data.rate_limits -and $data.rate_limits.seven_day -and
    ($null -ne $data.rate_limits.seven_day.used_percentage)) {
    $sd = $data.rate_limits.seven_day
    $pct = [double]$sd.used_percentage
    $pctInt = [int][Math]::Round($pct)
    $bar = Make-Bar $pct 8
    $block = "7d $bar ${pctInt}%"
    if ($sd.resets_at) { $block += " ($(Time-Remaining ([long]$sd.resets_at)))" }
    $parts.Add($block)
}

[Console]::Write($parts -join " | ")
