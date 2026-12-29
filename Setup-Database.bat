@echo off
title Restaurant Inventory Management System - Database Setup
color 0b
echo ==============================================================================
echo        RESTAURANT INVENTORY MANAGEMENT SYSTEM - DATABASE SETUP
echo             Course: ICT 222(3) - Sabaragamuwa University
echo ==============================================================================
echo.
echo Checking for XAMPP MySQL installation...
if not exist "C:\xampp\mysql\bin\mysql.exe" (
    echo [ERROR] XAMPP MySQL was not found at C:\xampp\mysql\bin\mysql.exe!
    echo Please make sure XAMPP is installed or import Database\restaurant_inventory_db.sql manually via phpMyAdmin.
    echo.
    pause
    exit /b 1
)

echo.
echo Importing 'restaurant_inventory_db.sql' into MySQL server at localhost:3306...
echo (Ensure Apache and MySQL services are started in the XAMPP Control Panel)
echo.

"C:\xampp\mysql\bin\mysql.exe" -u root -h localhost --port=3306 < "%~dp0RestaurantInventorySystem\Database\restaurant_inventory_db.sql"

if %ERRORLEVEL% equ 0 (
    echo.
    echo ==============================================================================
    echo [SUCCESS] Database 'restaurant_inventory_db' imported successfully!
    echo All 11 tables, triggers, and sample data have been initialized.
    echo.
    echo Default User Accounts:
    echo   1. Administrator:  Username: admin   Password: admin123  (Role: Admin)
    echo   2. Staff Member:   Username: staff   Password: staff123  (Role: Staff)
    echo ==============================================================================
) else (
    echo.
    echo [ERROR] Database import failed! (Error Code: %ERRORLEVEL%)
    echo Please check that MySQL is STARTED in your XAMPP Control Panel.
    echo Alternatively, open http://localhost/phpmyadmin in your browser and import:
    echo   %~dp0RestaurantInventorySystem\Database\restaurant_inventory_db.sql
)

echo.
pause
