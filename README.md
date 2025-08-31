# Bicycle Rental System

A modern, professional web application for managing bicycle rentals, built with PHP, MySQL, HTML, CSS, and JavaScript. Designed for use with XAMPP on Windows.

---

## 🚀 Getting Started

### 1. Prerequisites
- **XAMPP** installed (https://www.apachefriends.org/index.html)
- **PHP** and **MySQL** enabled in XAMPP
- A web browser (Chrome, Edge, Firefox, etc.)

### 2. Setup Steps

#### a. Clone or Copy the Project
- Place the entire `bicycle_rental` folder inside your XAMPP `htdocs` directory:
  - Example: `C:\xampp\htdocs\bicycle_rental`

#### b. Start XAMPP
- Open the XAMPP Control Panel
- Start **Apache** and **MySQL** modules

#### c. Create the Database
1. Open your browser and go to [http://localhost/phpmyadmin](http://localhost/phpmyadmin)
2. Click **New** and create a database named `bicyclerental`
3. In phpMyAdmin, select the `bicyclerental` database
4. Click **Import** and select the `database_schema.sql` file from your project folder
5. Click **Go** to import the tables

#### d. Update the Database Schema (Important!)
- Visit [http://localhost/bicycle_rental/backend/update_schema.php](http://localhost/bicycle_rental/backend/update_schema.php) in your browser
- This script ensures all required columns are present and updates your database for the latest features

#### e. Insert Sample Data
- Visit [http://localhost/bicycle_rental/backend/insert_sample_bicycles.php](http://localhost/bicycle_rental/backend/insert_sample_bicycles.php) in your browser
- This will add professional sample bicycles for testing

---

## 🏁 How to Use

### 1. Access the Application
- Go to [http://localhost/bicycle_rental/frontend/index.html](http://localhost/bicycle_rental/frontend/index.html)

### 2. Register & Login
- Register a new user or log in with an existing account
- After login, you'll be redirected to the **Dashboard**

### 3. Main Features
- **Dashboard:** Quick stats and navigation
- **Browse Bicycles:** Filter and rent available bikes
- **My Rentals:** View, end, and pay for your rentals
- **Maintenance:** View/add maintenance records
- **Theft Reports:** Report and view thefts
- **Logout:** Securely log out from the system

### 4. Admin/Advanced Usage
- You can manually add/edit bicycles, users, rentals, etc. via phpMyAdmin
- For further customization, edit the PHP, HTML, CSS, and JS files in the project

---

## 🛠 Troubleshooting
- If you see errors about missing columns, always run `update_schema.php` after importing the database
- If you want to reset sample data, clear tables in phpMyAdmin and re-run `insert_sample_bicycles.php`
- Make sure Apache and MySQL are running in XAMPP

---

## 📄 Project Structure
- `frontend/` — All HTML, CSS, JS files (user interface)
- `backend/` — All PHP scripts (API, logic, database)
- `database_schema.sql` — Database structure
- `README.md` — This file

---

## 💡 Customization
You can tweak any part of the project: UI, backend, database, features, logic, etc. Just edit the relevant files and refresh your browser.

---

## 📬 Support
If you have questions or want to add features, just ask your AI assistant or refer to the code comments for guidance.

---

Enjoy using the **Bicycle Rental System**!
