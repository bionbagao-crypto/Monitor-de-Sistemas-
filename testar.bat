@echo off
gcc -std=c11 -Wall -Wextra -Wpedantic -Iinclude tests\testes.c src\sensores.c src\leituras.c src\alarmes.c -o testes.exe
if errorlevel 1 (
    echo Erro ao compilar os testes.
    pause
    exit /b 1
)
testes.exe
pause
