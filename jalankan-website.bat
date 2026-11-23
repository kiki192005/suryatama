@echo off
title Server Website PT. Suryatama Indonesia
color 0A
cls
echo ==========================================================
echo   Menyalakan Server Website PT. Suryatama Indonesia...
echo ==========================================================
echo.
set "PATH=C:\Program Files\nodejs;%PATH%"
cd /d "C:\suryatama"

echo [1/2] Sedang menyalakan server lokal Next.js...
echo [2/2] Browser akan OTOMATIS terbuka begitu server siap (sekitar 5-10 detik).
echo.
echo ==========================================================
echo  PENTING: JANGAN TUTUP JENDELA INI SELAMA MEMBUKA WEBSITE!
echo  (Jika jendela ini ditutup, maka websitenya ikut mati)
echo ==========================================================
echo.

:: Tunggu sampai port 3000 siap dan merespons, lalu buka browser secara otomatis
start "" powershell -NoProfile -WindowStyle Hidden -Command "for ($i=0; $i -lt 40; $i++) { Start-Sleep -Seconds 1; try { $r = Invoke-WebRequest -Uri 'http://localhost:3000' -UseBasicParsing -TimeoutSec 2; if ($r.StatusCode -eq 200) { Start-Process 'http://localhost:3000'; break; } } catch {} }"

call npm.cmd run dev
pause
