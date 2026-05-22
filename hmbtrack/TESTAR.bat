@echo off
title HMB Track - Teste
cd /d "%~dp0"
echo Abrindo http://localhost:5500
start "" "http://localhost:5500"
npx --yes serve -l 5500
