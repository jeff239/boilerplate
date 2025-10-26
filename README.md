# Spring Lessons

A small Spring Boot 3.5 demo application showcasing several common features:

- REST controllers (Web)
- JWT generation/validation (JJWT)
- Security with Spring Security and a custom filter
- JPA/Hibernate with H2 in-memory database by default (MSSQL profile available)
- Thymeleaf views (simple index page)
- Email sending (simulated by default) and PDF generation utilities
- Spring Batch skeleton
- Spring Shell commands

This project is meant for learning and quick experimentation.

## Requirements
- Java 17+
- Maven 3.9+

## Quick start

1) Build

```
./mvnw clean package
```

2) Run (H2 in-memory, default profile)

```
./mvnw spring-boot:run
```

The app starts on http://localhost:8080 (unless you change the port).

3) Open the home page

- http://localhost:8080/

You should see a small index page rendered with Thymeleaf.

## Profiles and DataSource

By default, the app uses H2 in-memory with settings from `src/main/resources/application.properties`:

```
spring.datasource.url=jdbc:h2:mem:testdb;DB_CLOSE_DELAY=-1;MODE=MSSQLServer
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

To try Microsoft SQL Server, use the `mssql` profile which reads `src/main/resources/application-mssql.properties`:

```
./mvnw spring-boot:run -Dspring-boot.run.profiles=mssql
```

Or with a packaged jar:

```
java -jar target/spring_lessons-0.0.1-SNAPSHOT.jar --spring.profiles.active=mssql
```

Adjust the connection properties in `application-mssql.properties` for your SQL Server instance.

## Configuration highlights

Logging (Logback):
- Global level: `logging.level.root=INFO`
- Package override: `logging.level.com.spring.spring_lessons=DEBUG`
- File output: `logging.file.name=target/spring-lessons.log`

Thymeleaf:
- `spring.thymeleaf.cache=false` in dev to hot‑reload templates

Mail:
- If mail properties are left blank, sending is simulated and logged only
- Configure `spring.mail.*` to enable real sending

JWT:
- The app ships with a demo secret in code. For production, define your own Base64 secret via:
  - `app.security.jwt.secret`
  - `app.security.jwt.ttl-seconds`

See comments inside `application.properties` for more tips.

## REST API

A few example endpoints are available.

Home / Thymeleaf:
- GET `/` → Renders `templates/index.html`

JWT demo (controller `AuthController` under `/api/jwt`):
- POST `/api/jwt` with JSON `{ "subject": "alice" }` → returns `{ "token": "..." }`
- POST `/api/jwt/validate` with JSON `{ "token": "<jwt>" }` → returns `{ "subject": "alice" }`

General API samples (see `ApiController`):
- GET `/api/hello` → returns a greeting JSON
- GET `/api/users` → basic user list examples (uses JPA repo)

Security:
- Spring Security is enabled; a `JwtAuthFilter` demonstrates how to parse Authorization headers

## Email and PDF utilities

- `MailService` will log emails by default; once SMTP is configured, it can send real messages
- `PdfService` shows both OpenPDF and Apache PDFBox usage to generate simple PDFs

There is also an email Thymeleaf template: `templates/email/order-history.html` you can adapt.

## Spring Batch & Shell

- `BatchConfig` contains a minimal batch job configuration you can expand
- `OrderShell` exposes a few basic commands when running the app with Spring Shell

Launch shell by running the app normally and attaching to the interactive shell in your terminal. For automated demos, refer to Spring Shell docs.

## Running tests

```
./mvnw -q -DskipTests=false test
```

Example tests live under `src/test/java`.

## Troubleshooting

- Port already in use → set `server.port` in `application.properties`
- SQL problems → confirm your profile and JDBC settings
- JWT invalid → ensure you’re using the same `app.security.jwt.secret` value that issued the token
- Emails not sending → without SMTP configured, messages are only logged

## Project metadata

- Java: 17
- Spring Boot: 3.5.x
- Key libs: Spring Security, Spring Data JPA, Spring Mail, Spring Batch, Spring Shell, JJWT, OpenPDF, Apache PDFBox

See also: `HELP.md` for framework‑generated help and tips.