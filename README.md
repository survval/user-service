Project: User Service (Spring Boot 3.5.4)

---

### ✅ Directory Structure

```
user-service/
├── Dockerfile
├── README.md
├── pom.xml
├── src/
│   ├── main/
│   │   ├── java/com/example/userservice/
│   │   │   ├── UserServiceApplication.java
│   │   │   ├── controller/AuthController.java
│   │   │   ├── service/UserService.java
│   │   │   ├── service/UserServiceImpl.java
│   │   │   ├── model/User.java
│   │   │   ├── repository/UserRepository.java
│   │   │   ├── dto/LoginRequest.java
│   │   │   ├── dto/RegisterRequest.java
│   │   │   ├── dto/AuthResponse.java
│   │   │   ├── security/JwtUtil.java
│   │   │   ├── security/SecurityConfig.java
│   │   │   ├── security/JwtAuthFilter.java
            └── config/TraceConfig.java
│   │   └── resources/
│   │       ├── application.yml
│   │       ├── application-dev.yml
│   │       ├── application-prod.yml
│   │       └── db/changelog/db.changelog-master.yaml
```

---

### ✅ Key Files (Highlights)

#### 🔧 `pom.xml` – Spring Boot 3.5.4 + Cloud 2025 + Micrometer Tracing
Includes updated dependencies for:
- Spring Cloud Config
- Eureka Discovery
- Micrometer + Zipkin (via Brave)
- Liquibase
- JWT (jjwt)

#### ⚙️ `application.yml`
Contains base app settings, actuator exposure, config server import, tracing enabled, and prometheus metrics enabled.

#### 🔐 `SecurityConfig.java`
Spring Security config with JWT filter, stateless session, and endpoint whitelisting.

#### 📦 `JwtUtil.java`
Handles generating and validating JWT tokens.

#### 📂 DTOs: `LoginRequest`, `RegisterRequest`, `AuthResponse`
Used for handling incoming auth requests and sending back tokens.

#### 🧱 `UserService` + `UserServiceImpl`
Business logic for register and login with encoded passwords.

#### 📄 `Liquibase`: `db.changelog-master.yaml`
Tracks DB schema changes like creating the `users` table.

#### 🐳 `Dockerfile`
Standard image for running the Spring Boot jar (copied from target folder).