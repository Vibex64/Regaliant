@echo off
setlocal
pushd "%~dp0" || exit /b 1
set "DS_NATIVE_PRESSURE_VRAM_PCT=82"
set "DS_NATIVE_ROOM_VRAM_PCT=68"
start "" "regaliant-launcher.exe"
popd
endlocal
