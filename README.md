# MediCare Medicine Management System

Professional medicine management website built for Laravel, MySQL, Bootstrap 5, and Breeze-style authentication.

## Features

- Login, registration, forgot password, email verification, remember me, profile management, change password, and logout.
- Admin and patient roles with route middleware.
- Admin dashboard statistics, Chart.js analytics, recent activities, reports, activity logs, settings, patients, categories, and medicine CRUD.
- Patient dashboard, searchable available medicines, medicine details, PDF medicine information download, and reminder schedule.
- Medicine image upload with validation and public storage.
- PDF reports with DomPDF and Excel export with Laravel Excel.
- Bootstrap 5 responsive dashboard, Font Awesome icons, sidebar navigation, top navigation, cards, DataTables, SweetAlert confirmations, and dark mode.

## Requirements

- PHP 8.0.2+
- Composer 2+
- MySQL 8+
- Node.js 20+ if you want to use Vite assets

This copy has been adjusted to run on the current XAMPP PHP 8.0.30 environment.

## Installation Commands

```bash
cd c:\xampp\htdocs\MediCare-Medicine-Management-System
composer install
copy .env.example .env
php artisan key:generate
php artisan storage:link
php artisan migrate --seed
php -S 127.0.0.1:8001 -t public
```

On this XAMPP/PHP 8.0 Windows setup, use `php -S 127.0.0.1:8001 -t public` or double-click `START_MEDICARE.bat`. The `php artisan serve` command can crash because of a Laravel 9 ServeCommand parsing issue on this platform.

Optional frontend build:

```bash
npm install
npm run build
```

## Laravel Generation Commands Used

```bash
composer require laravel/framework:^9.52 laravel/tinker
composer require laravel/breeze --dev
php artisan breeze:install blade
php artisan make:middleware RoleMiddleware
php artisan make:model Medicine -mfs
php artisan make:model MedicineCategory -mfs
php artisan make:model MedicineReminder -m
php artisan make:model ActivityLog -m
php artisan make:controller Admin/DashboardController
php artisan make:controller Admin/MedicineController --resource --model=Medicine
php artisan make:controller Admin/CategoryController --resource --model=MedicineCategory
php artisan make:controller Admin/PatientController
php artisan make:controller Admin/ReportController
php artisan make:controller Admin/ActivityLogController
php artisan make:controller Patient/DashboardController
php artisan make:controller Patient/MedicineController
php artisan make:controller Patient/ReminderController
php artisan make:request MedicineRequest
php artisan make:request CategoryRequest
php artisan make:request ReminderRequest
php artisan make:seeder DatabaseSeeder
php artisan migrate --seed
```

## Admin Login

- Email: `admin@example.com`
- Password: `admin123`

## Database Schema

`users`: id, name, email, email_verified_at, password, role, phone, address, remember_token, created_at, updated_at

`medicine_categories`: id, category_name, description, created_at, updated_at

`medicines`: id, medicine_code, name, generic_name, brand_name, medicine_category_id, category, description, dosage, quantity, expiry_date, manufacturing_date, price, manufacturer, prescription_required, image, status, created_at, updated_at

`medicine_reminders`: id, user_id, medicine_id, reminder_time, frequency, status, created_at, updated_at

`activity_logs`: id, user_id, activity, created_at, updated_at

## Folder Structure

```text
app/
  Exports/MedicinesExport.php
  Http/Controllers/Auth
  Http/Controllers/Admin
  Http/Controllers/Patient
  Http/Middleware/RoleMiddleware.php
  Http/Requests
  Models
  Services
database/
  factories
  migrations
  seeders/DatabaseSeeder.php
resources/views/
  admin
  auth
  exports
  layouts
  patient
  profile
routes/web.php
public/assets/medicine-placeholder.svg
```

## Notes

The project is source-complete, but dependencies were not installed in this environment because the available PHP CLI is 8.0.30 and Laravel 12 requires newer PHP. Upgrade XAMPP/PHP to 8.3+, then run the installation commands above.
