param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d{4}-\d{2}-\d{2}$')]
    [string]$Date,

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(?:-[a-z0-9]+)*$')]
    [string]$Slug
)

$repoRoot = Split-Path -Parent $PSScriptRoot
$target = Join-Path $repoRoot "assignments\$Date-$Slug"
$template = Join-Path $repoRoot 'templates\assignment\README.md'

if (Test-Path -LiteralPath $target) {
    Write-Error "目标目录已存在：$target"
    exit 1
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -LiteralPath $template -Destination (Join-Path $target 'README.md')

Write-Output "已创建：$target"
Write-Output '下一步：放入 index.html 和 plan.docx，并更新根目录 index.html 的作业列表。'
