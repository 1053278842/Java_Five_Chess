# 直接运行（会先增量编译）
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$build = Join-Path $root 'build'

if (-not (Test-Path (Join-Path $build 'classes'))) {
    & (Join-Path $PSScriptRoot 'build.ps1')
}

$java = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'bin\java.exe' } else { 'java' }
Push-Location $root
try {
    & $java -cp (Join-Path $build 'classes') UI.GameFrame
} finally {
    Pop-Location
}