@echo off
chcp 65001 >nul
title G7 Manager - Quan ly thiet bi & dieu phoi show
cd /d "%~dp0"
if not exist g7-server.exe (
  echo [LOI] Khong tim thay g7-server.exe trong thu muc nay.
  echo Hay giai nen lai toan bo goi G7-Manager-v1.0 roi chay lai.
  pause
  exit /b 1
)
echo.
echo  ================================================
echo   G7 Manager dang khoi dong...
echo   Trinh duyet se tu mo http://localhost:8080
echo   Dang nhap mau: giamdoc / 123456
echo   DONG CUA SO NAY = TAT APP  ^(du lieu van con trong g7.db^)
echo  ================================================
echo.
g7-server.exe %*
if errorlevel 1 (
  echo.
  echo App da dung do loi. Xem thong bao phia tren.
  pause
)
