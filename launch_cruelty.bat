@echo off
setlocal
set "MOD_DIR=%~dp0"
set "PCK=%MOD_DIR%build\CRUELTY.pck"
if not defined CRUEL_DIR set "CRUEL_DIR=C:\Program Files (x86)\Steam\steamapps\common\CRUEL"
if not exist "%CRUEL_DIR%\Cruel.exe" (
  echo Cruel.exe not found in "%CRUEL_DIR%".
  echo Set CRUEL_DIR to your CRUEL install folder and run again.
  exit /b 1
)
if not exist "%PCK%" (
  echo Missing "%PCK%". Re-extract the CRUELTY folder and run again.
  exit /b 1
)
start "" "%CRUEL_DIR%\Cruel.exe" --main-pack "%PCK%" %*
exit /b 0
