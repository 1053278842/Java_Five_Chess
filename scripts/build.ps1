# 编译整个项目，产出 build/classes 与 build/FiveChess.jar
param([switch]$Clean)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'src'
$build = Join-Path $root 'build'
$classes = Join-Path $build 'classes'

if ($Clean -and (Test-Path $build)) {
    Remove-Item $build -Recurse -Force
}
New-Item -ItemType Directory -Force $classes | Out-Null

$javac = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'bin\javac.exe' } else { 'javac' }
$jar = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'bin\jar.exe' } else { 'jar' }

Write-Host "==> javac ($javac)"
$sources = Get-ChildItem $src -Recurse -Filter *.java | ForEach-Object { $_.FullName }
& $javac -encoding UTF-8 -d $classes $sources
if ($LASTEXITCODE -ne 0) { throw "编译失败，退出码 $LASTEXITCODE" }

# 资源文件：把 src\img 拷进 classpath（代码用 /img/xxx.png 读取）
if (Test-Path (Join-Path $src 'img')) {
    Copy-Item (Join-Path $src 'img') (Join-Path $classes 'img') -Recurse -Force
}

Write-Host "==> jar"
& $jar --create --file (Join-Path $build 'FiveChess.jar') `
    --main-class UI.GameFrame -C $classes .
if ($LASTEXITCODE -ne 0) { throw "打包 jar 失败，退出码 $LASTEXITCODE" }

Write-Host "完成：build\classes、build\FiveChess.jar"