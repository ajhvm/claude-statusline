# Install Claude Code status line configuration (Windows)
$ErrorActionPreference = "Stop"

$claudeDir = "$env:USERPROFILE\.claude"
$scriptDir = $PSScriptRoot

New-Item -ItemType Directory -Force -Path $claudeDir | Out-Null

Copy-Item "$scriptDir\statusline-command.ps1" "$claudeDir\statusline-command.ps1" -Force

$settingsFile = "$claudeDir\settings.json"
$command = "powershell.exe -NoProfile -File \`"$claudeDir\statusline-command.ps1\`""
$statusLine = @{ type = "command"; command = $command }

if (Test-Path $settingsFile) {
    $settings = Get-Content $settingsFile -Raw | ConvertFrom-Json
    $settings | Add-Member -MemberType NoteProperty -Name "statusLine" -Value $statusLine -Force
    $settings | ConvertTo-Json -Depth 10 | Set-Content $settingsFile -Encoding UTF8
    Write-Host "Updated existing settings.json with statusLine config."
} else {
    @{ statusLine = $statusLine } | ConvertTo-Json -Depth 10 | Set-Content $settingsFile -Encoding UTF8
    Write-Host "Created settings.json with statusLine config."
}

Write-Host "Done! Status line will appear next time you start Claude Code."
