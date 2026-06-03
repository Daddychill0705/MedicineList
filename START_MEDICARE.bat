@echo off
cd /d "%~dp0"
echo Starting MediCare Medicine Management System...
echo Open http://127.0.0.1:8001 in your browser.
php -S 127.0.0.1:8001 -t public
