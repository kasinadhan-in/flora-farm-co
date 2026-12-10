# 🌸 Flora Farm Co

<p align="center">
  <strong>A Flower Farm E-Commerce Platform</strong><br/>
  Discover beautiful blooms, explore curated bouquets, and manage flower products through a dedicated farmer workspace.
</p>

<p align="center">
  <img alt="Java" src="https://img.shields.io/badge/Java-17-orange?logo=openjdk&logoColor=white"/>
  <img alt="Spring Boot" src="https://img.shields.io/badge/Spring%20Boot-4.0.10-6DB33F?logo=springboot&logoColor=white"/>
  <img alt="MySQL" src="https://img.shields.io/badge/Database-MySQL-4479A1?logo=mysql&logoColor=white"/>
  <img alt="Views" src="https://img.shields.io/badge/View-JSP%20%7C%20JSTL-blue"/>
  <img alt="Build" src="https://img.shields.io/badge/Build-Maven-C71A36?logo=apachemaven&logoColor=white"/>
</p>

---

## 🌷 About the Project

**Flora Farm Co** is a Java-based web application for a flower farm business. It brings together a customer-facing flower shop and a farmer workspace for managing products, with shopping-cart and order workflows.

> Screenshots will be added here once the application is running and the UI captures are ready.

## ✨ Key Features

| Area | What it includes |
|---|---|
| 🏡 Storefront | Home page and flower shop catalogue |
| 👤 Accounts | Customer registration and login |
| 🛒 Shopping | Cart and cart-item management |
| 📦 Orders | Checkout and order confirmation |
| 🌱 Farmer workspace | Farmer dashboard and product form |
| 🗃️ Data layer | JPA entities and repositories backed by MySQL |

## 🧰 Tech Stack

- **Language:** Java 17
- **Framework:** Spring Boot, Spring MVC
- **Persistence:** Spring Data JPA, Hibernate
- **Database:** MySQL
- **Frontend:** JSP, HTML, CSS, JavaScript, Bootstrap
- **Build tool:** Maven

## 🗂️ Project Structure

```text
flora-farm-co/
├── src/
│   ├── main/
│   │   ├── java/com/florafarm/
│   │   │   ├── controller/       # Authentication, shop, cart, checkout, farmer
│   │   │   ├── entity/           # User, Product, Cart, Order
│   │   │   ├── repository/       # Spring Data repositories
│   │   │   └── service/          # Business logic
│   │   ├── resources/
│   │   │   └── application.properties
│   │   └── webapp/WEB-INF/views/ # JSP pages and web assets
│   └── test/
├── .mvn/
├── mvnw
├── mvnw.cmd
└── pom.xml
```

## 🚀 Run Locally

### 1. Prerequisites

Make sure you have:

- JDK 17 installed
- MySQL Server running
- An IDE such as Spring Tool Suite / Eclipse, or a terminal

### 2. Clone the repository

```bash
git clone https://github.com/kasinadhan-in/flora-farm-co.git
cd flora-farm-co
```

### 3. Create the database

Create the database in MySQL:

```sql
CREATE DATABASE flower_farm;
```

The repository currently does not include a database dump. If your project was previously set up with an SQL export, import that schema/data into `flower_farm` before starting the application. Otherwise, ensure the required tables are created for the application.

### 4. Configure database credentials

The application reads its database settings from `src/main/resources/application.properties`. Set the following environment variables before running:

**Windows PowerShell**
```powershell
$env:DB_USERNAME="root"
$env:DB_PASSWORD="your_mysql_password"
```

**macOS / Linux**
```bash
export DB_USERNAME=root
export DB_PASSWORD=your_mysql_password
```

### 5. Start the application

**Windows**
```powershell
.\mvnw.cmd spring-boot:run
```

**macOS / Linux**
```bash
./mvnw spring-boot:run
```

Once Spring Boot starts successfully, open:

[`http://localhost:8080`](http://localhost:8080)

## 🧩 Notes

- Keep your database password private; do not commit local credentials.
- The project is configured as a WAR application and includes a Spring Boot servlet initializer.
- Database setup is required before the application can run correctly.

---

<p align="center">
  Made with 🌸 for flower lovers
</p>
