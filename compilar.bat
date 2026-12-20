@echo off
if not exist relatorios mkdir relatorios
gcc -std=c11 -Wall -Wextra -Wpedantic -Iinclude src\main.c src\sensores.c src\leituras.c src\alarmes.c src\ficheiros.c src\ordenacao.c -o MonitorDeSensores.exe
if errorlevel 1 (
    echo.
    echo Erro na compilacao.
    pause
    exit /b 1
)
echo.
echo Compilacao concluida com sucesso.
echo Execute: MonitorDeSensores.exe
pause
