# PlayPoint Web Application

A web-based PlayStation and Console Rental Management System built using **Java (JSP)**, **HTML**, and a **MySQL Database**. This project is built using NetBeans and uses the MySQL Connector JAR to manage records for items, customers, and transactions.

## 🛠️ Features
* **Authentication:** Secure Login and Logout system 
* **Item Management:** CRUD operations for consoles 
* **Customer Management:** CRUD operations for rental members 
* **Transaction & Returns:** Track ongoing rentals and process returns 

---

## 📂 Tech Stack & Dependencies
* **Frontend:** HTML, CSS, Java Server Pages (JSP)
* **Backend:** Java (Java EE / Jakarta EE)
* **Database:** MySQL
* **Driver:** `mysql-connector-j-9.5.0.jar` (Included in the `libs` folder)
* **Build Tool:** Apache Ant (NetBeans project structure)

---

## 🚀 How to Run

### 1. Prerequisites
* **Java Development Kit (JDK)** installed on your machine.
* **NetBeans IDE** (supports the `nbproject` configurations).
* **XAMPP / Wampserver** (for the local MySQL database).

### 2. Database Setup
1. Open **XAMPP** and start **Apache** and **MySQL**.
2. Go to `http://localhost/phpmyadmin` in your browser.
3. Create a new database (check your Java source code in the `src` folder for the exact database name, usually `playpoint`).
4. Create the required tables (Items, Customers, Transactions) according to your project's database schema.

### 3. Opening and Running in NetBeans
1. Open **NetBeans IDE**.
2. Click **File > Open Project** and select this project folder.
3. NetBeans will automatically recognize the project structures (`nbproject`, `libs`, and `src`).
4. Ensure the `mysql-connector-j-9.5.0.jar` inside the `libs` folder is added to your project's Libraries path.
5. Right-click the project name and select **Clean and Build**.
6. Right-click the project name and select **Run**. 

The server will automatically start and launch the dashboard in your default browser!
