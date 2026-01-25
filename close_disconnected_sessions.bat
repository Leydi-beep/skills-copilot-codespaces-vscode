@echo off
setlocal enabledelayedexpansion

echo ========================================
echo Script to Close Disconnected Sessions
echo ========================================
echo.

echo Mostrando todas las sesiones:
query session
echo.

echo Procesando sesiones desconectadas...
set count=0
set failed=0

for /f "tokens=2" %%a in ('query session ^| findstr /i /c:" Disc "') do (
    set session_id=%%a

    echo [INFO] Cerrando sesion desconectada ID: !session_id!

    :: Envia "Y" automaticamente a rwinsta y captura errores
    echo Y | rwinsta !session_id! >nul 2>&1
    if !errorlevel! neq 0 (
        echo [ERROR] Fallo al cerrar sesion ID: !session_id!
        set /a failed+=1
    ) else (
        set /a count+=1
    )
)

echo.
if !count! gtr 0 (
    echo [SUCCESS] Se cerraron !count! sesiones desconectadas.
) else (
    echo [INFO] No se encontraron sesiones desconectadas.
)

if !failed! gtr 0 (
    echo [WARNING] !failed! sesiones no pudieron cerrarse.
)

echo.
echo Verificando resultados:
query session | findstr /i "Disc"

echo.
echo ========================================
echo Proceso completado.
echo ========================================
pause