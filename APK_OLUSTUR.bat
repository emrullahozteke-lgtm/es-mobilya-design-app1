@echo off
title ES Mobilya Design - Android APK Olusturucu
echo ==================================================
echo  ES MOBILYA DESIGN - ANDROID APK PAKETI
echo ==================================================
echo.
where node >nul 2>nul
if %errorlevel% neq 0 (
  echo [HATA] Node.js bulunamadi. Lutfen https://nodejs.org adresinden kurun.
  pause
  exit /b 1
)
echo [1/4] Bagimliliklar yukleniyor...
call npm install
echo [2/4] Android projesi ekleniyor...
if not exist android (
  call npx cap add android
)
echo [3/4] Ikonlar ve web dosyalari senkronize ediliyor...
call npx cap sync android
echo [4/4] Android Studio aciliyor (Build ^> Build APK ile APK uretebilirsiniz)...
call npx cap open android
pause
