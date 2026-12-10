# Flora Farm Co 🌸

A flower-farm e-commerce web application built with Java and Spring Boot. The project provides a storefront for browsing products, customer accounts, shopping-cart and checkout flows, and a farmer-facing product dashboard.

## Technology Stack

- **Backend:** Java 17, Spring Boot 4.0.10, Spring MVC
- **Persistence:** Spring Data JPA, MySQL
- **View layer:** JSP, Jakarta JSTL
- **Build:** Maven
- **Web assets:** HTML, CSS, JavaScript

## Features

- Home page and product shop
- User registration and login
- Shopping cart
- Checkout and order confirmation
- Farmer dashboard
- Farmer product form for product management

## Project Structure

```text
flora-farm-co/
├── src/
│   ├── main/
│   │   ├── java/com/florafarm/
│   │   │   ├── controller/    # Web controllers
│   │   │   ├── entity/        # JPA entities
│   │   │   ├── repository/    # Data repositories
│   │   │   └── service/       # Application services
│   │   ├── resources/
│   │   └── webapp/
│   │       └── WEB-INF/views/ # JSP pages
│   └── test/
├── .mvn/
├── mvnw
├── mvnw.cmd
└── pom.xml
```

## Prerequisites

- JDK 17
- MySQL
- Git (optional)
- An IDE such as Spring Tool Suite / Eclipse, or Maven

## Configuration

The application connects to a MySQL database named `flower_farm`. Configure the database credentials using environment variables:

- `DB_USERNAME` — MySQL username (defaults to `root` in the current configuration)
- `DB_PASSWORD` — MySQL password

Create the `flower_farm` database before starting the application. The repository does not currently include a database dump or SQL initialization script, so make sure the required tables/schema are available in your local database.

## Run Locally

1. Clone the repository:

   ```bash
   git clone https://github.com/kasinadhan-in/flora-farm-co.git
   cd flora-farm-co
   ```

2. Set the database environment variables.

   **Windows PowerShell:**
   ```powershell
   $env:DB_USERNAME="root"
   $env:DB_PASSWORD="your_mysql_password"
   ```

   **macOS / Linux:**
   ```bash
   export DB_USERNAME=root
   export DB_PASSWORD=your_mysql_password
   ```

3. Run the application:

   **Windows:**
   ```powershell
   .\\mvnw.cmd spring-boot:run
   ```

   **macOS / Linux:**
   ```bash
   ./mvnw spring-boot:run
   ```

4. Open the local URL shown in the application startup logs (Spring Boot's default is `http://localhost:8080`).

## Notes

- Keep database passwords out of source control.
- This project is packaged as a WAR application.
- Database setup is a separate prerequisite because no SQL dump is included in this repository.

---

**Flora Farm Co** — Flower Farm E-Commerce Platform.
