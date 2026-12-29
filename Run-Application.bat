@echo off
title Restaurant Inventory Management System - Launch Application
color 0a
echo ==============================================================================
echo             RESTAURANT INVENTORY MANAGEMENT SYSTEM
echo                VB.NET Windows Forms Desktop Application
echo ==============================================================================
echo.

set EXE_PATH=%~dp0RestaurantInventorySystem\bin\Debug\net8.0-windows\RestaurantInventorySystem.exe

if exist "%EXE_PATH%" (
    echo Launching compiled desktop application...
    start "" "%EXE_PATH%"
) else (
    echo Executable not found in bin directory. Building and running via dotnet CLI...
    cd /d "%~dp0RestaurantInventorySystem"
    dotnet run
)

exit /b 0
