# C:\wbs\test\STMF32F4_Agent\flash.ps1
$OPENOCD = "C:\tooling\openocd-v0.12.0-i686-w64-mingw32\bin\openocd.exe"
$SCRIPTS = "C:\tooling\openocd-v0.12.0-i686-w64-mingw32\share\openocd\scripts"
$ELF = "build/STMF32F4_Agent.elf"  # 正斜杠，避免转义

if (-Not (Test-Path $ELF)) {
    Write-Host "错误: 找不到 $ELF，请先编译" -ForegroundColor Red
    exit 1
}

& $OPENOCD -f "$SCRIPTS\board\stm32f4discovery.cfg" -c "program $ELF verify reset exit"

if ($LASTEXITCODE -eq 0) {
    Write-Host "烧录成功!" -ForegroundColor Green
} else {
    Write-Host "烧录失败" -ForegroundColor Red
}