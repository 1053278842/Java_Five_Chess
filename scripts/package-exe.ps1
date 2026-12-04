# 打包成 Windows 安装程序（exe）或免安装目录（-Portable）
# 依赖：JDK 17+（jpackage）、WiX Toolset 3.14（只有打 exe 时需要，会自动下载到 .tools\wix）
param(
    [string]$Version = '1.0.0',
    [string]$WixDir = '',
    [switch]$Portable,
    [switch]$SkipBuild
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$build = Join-Path $root 'build'
$dist = Join-Path $root 'dist'

if (-not $SkipBuild) {
    & (Join-Path $PSScriptRoot 'build.ps1') -Clean
}

$jarName = 'FiveChess.jar'
$jar = Join-Path $build $jarName
if (-not (Test-Path $jar)) { throw "找不到 $jar，请先运行 scripts/build.ps1" }

# 1. 找 jpackage
$jpackage = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'bin\jpackage.exe' } else { 'jpackage' }
if (-not (Get-Command $jpackage -ErrorAction SilentlyContinue)) {
    throw '找不到 jpackage：请安装 JDK 17+ 并设置 JAVA_HOME（或把 bin 目录加进 PATH）。'
}

# 2. 找 WiX（jpackage 打 exe/msi 必需，且只支持 WiX 3.x）
if (-not $Portable) {
    $candle = $null
    foreach ($candidate in @($WixDir, $env:WIX, (Join-Path $root '.tools\wix'))) {
        if ($candidate -and (Test-Path (Join-Path $candidate 'candle.exe'))) { $candle = $candidate; break }
    }
    if (-not $candle) {
        $cmd = Get-Command candle.exe -ErrorAction SilentlyContinue
        if ($cmd) { $candle = Split-Path -Parent $cmd.Source }
    }
    if (-not $candle) {
        Write-Host '==> 未找到 WiX，自动下载 WiX 3.14 到 .tools\wix ...'
        $zip = Join-Path $build 'wix314.zip'
        New-Item -ItemType Directory -Force $build | Out-Null
        Invoke-WebRequest -Uri 'https://github.com/wixtoolset/wix3/releases/download/wix3141rtm/wix314-binaries.zip' -OutFile $zip
        Expand-Archive -Path $zip -DestinationPath (Join-Path $root '.tools\wix') -Force
        $candle = Join-Path $root '.tools\wix'
    }
    $env:Path = "$candle;$env:Path"
    Write-Host "==> WiX: $candle"
}

# 3. jpackage 输入目录只能放 jar
$staging = Join-Path $build 'jpackage-input'
if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
New-Item -ItemType Directory -Force $staging | Out-Null
Copy-Item $jar (Join-Path $staging $jarName)
New-Item -ItemType Directory -Force $dist | Out-Null

$common = @(
    '--name', 'FiveChess',
    '--app-version', $Version,
    '--input', $staging,
    '--main-jar', $jarName,
    '--main-class', 'UI.GameFrame',
    '--dest', $dist,
    '--vendor', 'NINGMEI',
    '--description', '五子棋：15×15 双人本地对战',
    '--icon', (Join-Path $root 'images\app.ico')
)

if ($Portable) {
    Write-Host '==> jpackage app-image（免安装目录）'
    & $jpackage --type app-image @common
    if ($LASTEXITCODE -ne 0) { throw "jpackage 失败，退出码 $LASTEXITCODE" }
    $zip = Join-Path $dist "FiveChess-$Version-portable.zip"
    if (Test-Path $zip) { Remove-Item $zip -Force }
    Compress-Archive -Path (Join-Path $dist 'FiveChess') -DestinationPath $zip
    Write-Host "完成：$zip"
} else {
    Write-Host '==> jpackage exe（每用户安装，免管理员）'
    & $jpackage --type exe @common --win-per-user-install --win-menu --win-shortcut
    if ($LASTEXITCODE -ne 0) { throw "jpackage 失败，退出码 $LASTEXITCODE" }
    Write-Host "完成：$(Join-Path $dist "FiveChess-$Version.exe")"
}