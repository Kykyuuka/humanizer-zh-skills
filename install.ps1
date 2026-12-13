# 安装五个中文 humanizer skill
# 用法：
#   .\install.ps1                          # 装到 ~/.agents/skills（DSH 默认）
#   .\install.ps1 -Target "$HOME\.claude\skills"   # 装到 Claude Code
param(
    [string]$Target = "$env:USERPROFILE\.agents\skills"
)

$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'skills'

if (-not (Test-Path $src)) { throw "找不到 skills 目录：$src" }
if (-not (Test-Path $Target)) {
    New-Item -ItemType Directory -Force -Path $Target | Out-Null
    Write-Host "已创建目录：$Target"
}

$installed = @()
Get-ChildItem $src -Directory | ForEach-Object {
    $dest = Join-Path $Target $_.Name
    if (Test-Path $dest) {
        Write-Host "覆盖：$($_.Name)" -ForegroundColor Yellow
        Remove-Item $dest -Recurse -Force
    }
    Copy-Item $_.FullName $dest -Recurse -Force
    $installed += $_.Name
}

Write-Host ""
Write-Host "已安装 $($installed.Count) 个 skill 到 $Target" -ForegroundColor Green
$installed | ForEach-Object { Write-Host "  - $_" }
Write-Host ""
Write-Host "提示：不要再同时挂通用 humanizer（只吃「去 AI 味」的那类），触发词会打架。"
