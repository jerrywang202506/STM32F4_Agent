#!/bin/bash
# C:\wbs\test\STMF32F4_Agent\flash.sh

export PATH="/c/tooling/openocd-v0.12.0-i686-w64-mingw32/bin:$PATH"

ELF="build/STMF32F4_Agent.elf"

if [ ! -f "$ELF" ]; then
    echo "错误: 找不到 $ELF，请先编译"
    exit 1
fi

openocd -f /c/tooling/openocd-v0.12.0-i686-w64-mingw32/share/openocd/scripts/board/stm32f4discovery.cfg \
  -c "program $ELF verify reset exit"

if [ $? -eq 0 ]; then
    echo "烧录成功!"
else
    echo "烧录失败"
    exit 1
fi