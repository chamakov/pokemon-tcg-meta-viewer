@echo off
setlocal
set "ROOT=%~dp0"
set "ARCHIVE=%ROOT%dist\pokemon-tcg-meta-viewer.zip"
set "VIEWER=%ROOT%viewer"

if /I "%~1"=="--clean" (
  if exist "%VIEWER%" rmdir /s /q "%VIEWER%"
  echo Carpeta viewer eliminada / Removed viewer folder.
  exit /b 0
)

if /I "%~1"=="--pack" (
  if not exist "%VIEWER%\index.html" (
    echo Error: viewer\index.html no existe / does not exist.
    exit /b 1
  )
  powershell -NoProfile -Command "Compress-Archive -Path '%VIEWER%\*' -DestinationPath '%ARCHIVE%' -Force"
  echo Paquete comprimido / Packed: %ARCHIVE%
  exit /b 0
)

if not exist "%ARCHIVE%" (
  echo Error: No se encontro %ARCHIVE%
  exit /b 1
)

if /I "%~1"=="--extract" (
  if exist "%VIEWER%" rmdir /s /q "%VIEWER%"
)

if not exist "%VIEWER%\index.html" (
  echo Extrayendo / Extracting %ARCHIVE% ...
  powershell -NoProfile -Command "Expand-Archive -Path '%ARCHIVE%' -DestinationPath '%VIEWER%' -Force"
)

if /I "%~1"=="--extract" (
  echo Listo / Ready: %VIEWER%\index.html
  exit /b 0
)

echo Abriendo / Opening %VIEWER%\index.html ...
start "" "%VIEWER%\index.html"
