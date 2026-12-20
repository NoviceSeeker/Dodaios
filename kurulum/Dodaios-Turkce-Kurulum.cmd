@echo off
setlocal
chcp 65001 >nul
title Dodaios Turkce - Kurulum

echo.
echo  Dodaios Turkce kurulumu
echo  -----------------------
echo  Kaynak : https://github.com/NoviceSeeker/Dodaios  (dal: turkce)
echo  Hedef  : %USERPROFILE%\.dodaios
echo.
echo  Resmi Dodaios kurulum programi, Turkce dal icin calistirilir.
echo  Gerekenler: Git, Node.js ve Python 3.11-3.14 (3.15 desteklenmez).
echo  Ilk kurulum 10-30 dakika surebilir.
echo  Ayni dosyayi tekrar calistirmak uygulamayi gunceller.
echo.
pause

set "PS1=%TEMP%\dodaios-turkce-kurulum.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -UseBasicParsing -Uri 'https://raw.githubusercontent.com/NoviceSeeker/Dodaios/turkce/kurulum/kurulum.ps1' -OutFile $env:PS1"
if errorlevel 1 (
  echo.
  echo  Kurulum betigi indirilemedi. Internet baglantisini kontrol edin.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" %*
set CODE=%ERRORLEVEL%

echo.
if "%CODE%"=="0" (
  echo  Kurulum bitti. Uygulamada Ayarlar - Diller bolumunden Turkce'yi secin.
) else (
  echo  Kurulum hata kodu %CODE% ile bitti. Ekrandaki mesaji kaydedip paylasin.
)
echo.
pause
exit /b %CODE%
