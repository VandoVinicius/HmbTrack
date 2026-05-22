@echo off
title HMB Track - Teste Firebase
cd /d "%~dp0"
echo.
echo  HMB Track - subindo servidor...
echo  Abra: http://localhost:5500
echo  Feche esta janela para parar o servidor.
echo.
start "" "http://localhost:5500"
npx --yes serve -l 5500
