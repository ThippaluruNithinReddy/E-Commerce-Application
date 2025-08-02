# E-commerce Microservices Platform Documentation

## Project Overview

This project is a comprehensive e-commerce platform built using Spring Boot microservices architecture with Spring Cloud 2024. The platform follows modern microservices design patterns and provides a scalable, distributed system for handling e-commerce operations.

**Created by:** TNR  
**Version:** 1.0.0  
**Last Updated:** July 7, 2025  
**Java Version:** 17  
**Spring Boot Version:** 3.2.5  
**Spring Cloud Version:** 2023.0.1  

## Architecture Overview

The project implements a microservices architecture with the following core components:

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   API Gateway   │────│ Discovery Server│────│  Config Server  │
│    (Port 8080)  │    │   (Port 8761)   │    │   (Port 8888)   │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │
         ├── Routes to microservices
         │
┌─────────────────┐
│  Auth Service   │
│   (Port 8081)   │
└─────────────────┘
```

## Implemented Microservices

### 1. Discovery Server (Eureka Server)
- **Location:** `discovey-server/`
- **Port:** 8761
- **Purpose:** Service registry and discovery
- **Main Class:** `DiscoveryServerApplication.java`
- **Features:**
  - Netflix Eureka Server
  - Service registration and discovery
  - Health monitoring of registered services
  - Web dashboard for service monitoring

### 2. Config Server
- **Location:** `config-server/`
- **Port:** 8888
- **Purpose:** Centralized configuration management
- **Main Class:** `ConfigServerApplication.java`
- **Features:**
  - Centralized configuration management
  - Environment-specific configurations
  - Dynamic configuration refresh
  - Configuration versioning and history
  - Secure property encryption support
  - Local file system configuration source

#### Configuration Files:
- `shared-config/api-gateway.yml` - Gateway routing configuration
- `shared-config/auth-service.yml` - Authentication service configuration

### 3. API Gateway
- **Location:** `api-gateway/`
- **Port:** 8080
- **Purpose:** Single entry point for all client requests
- **Main Class:** `ApiGatewayApplication.java`
- **Technology:** Spring Cloud Gateway (WebFlux)
- **Features:**
  - Request routing to appropriate microservices
  - Service discovery integration
  - Client-side load balancing
  - Reactive, non-blocking I/O
  - Route predicates and filters

#### Current Routes:
- `/uaa/**` → Auth Service (load-balanced)

### 4. Auth Service
- **Location:** `auth-service/`
- **Port:** 8081
- **Context Path:** `/uaa`
- **Purpose:** Authentication and authorization
- **Main Class:** `AuthServiceApplication.java`
- **Database:** MySQL (configured), H2 for development
- **Features:**
  - User registration and authentication
  - JWT-based stateless authentication
  - Refresh token management
  - Role-based authorization (USER, ADMIN)
  - Password encryption with BCrypt
  - RESTful API endpoints

#### API Endpoints:
- `POST /uaa/api/auth/login` - User authentication
- `POST /uaa/api/auth/register` - User registration
- `POST /uaa/api/auth/refresh-token` - Token refresh
- Additional user management endpoints

#### Database Schema:
- **Tables:**
  - `users` - User credentials and information
  - `roles` - Role definitions (USER, ADMIN)
  - `user_roles` - User-role mapping (many-to-many)
  - `refresh_tokens` - JWT refresh token management

#### Security Features:
- JWT token generation and validation
- BCrypt password hashing
- Role-based access control
- Spring Security integration
- Token expiration: 24 hours (configurable)
- Refresh token expiration: 7 days (configurable)

## Technology Stack

### Core Technologies:
- **Java 17** - Programming language
- **Spring Boot 3.2.5** - Application framework
- **Spring Cloud 2023.0.1** - Microservices framework
- **Maven** - Build and dependency management

### Spring Cloud Components:
- **Spring Cloud Gateway** - API Gateway
- **Netflix Eureka** - Service discovery
- **Spring Cloud Config** - Configuration management
- **Spring Cloud LoadBalancer** - Client-side load balancing

### Security:
- **Spring Security** - Security framework
- **JWT (JSON Web Tokens)** - Authentication tokens
- **BCrypt** - Password hashing

### Database:
- **MySQL** - Production database
- **H2** - Development/testing database
- **Spring Data JPA** - Data access layer
- **Hibernate** - ORM framework

### Additional Libraries:
- **Spring Boot Actuator** - Monitoring and management
- **Spring Boot DevTools** - Development utilities
- **Jackson** - JSON processing
- **Validation API** - Request validation

## Project Structure

```
ecommerce-microservices/
├── pom.xml                     # Parent POM with dependency management
├── discovey-server/            # Eureka Discovery Server
│   ├── pom.xml
│   └── src/main/java/com/ecommerce/discovery/
├── config-server/              # Spring Cloud Config Server
│   ├── pom.xml
│   ├── src/main/java/com/ecommerce/config/
│   └── src/main/resources/shared-config/
├── api-gateway/                # Spring Cloud Gateway
│   ├── pom.xml
│   └── src/main/java/com/ecommerce/gateway/
└── auth-service/               # Authentication & Authorization Service
    ├── pom.xml
    ├── src/main/java/com/ecommerce/auth/
    │   ├── config/             # Security configuration
    │   ├── controller/         # REST controllers
    │   ├── dto/               # Data Transfer Objects
    │   ├── entity/            # JPA entities
    │   ├── exception/         # Exception handling
    │   ├── repository/        # Data repositories
    │   ├── security/          # JWT utilities
    │   └── service/           # Business logic
    └── src/main/resources/
        ├── schema.sql         # Database schema
        ├── data.sql          # Initial data
        └── bootstrap.yml     # Bootstrap configuration
```

## Key Features Implemented

### 1. Service Discovery & Registration
- All services automatically register with Eureka
- Dynamic service discovery
- Health check monitoring
- Service instance load balancing

### 2. Centralized Configuration
- All service configurations managed centrally
- Environment-specific property files
- Dynamic configuration refresh capability
- Secure configuration management

### 3. API Gateway Routing
- Single entry point for all client requests
- Automatic service discovery and routing
- Load balancing across service instances
- Path-based routing configuration

### 4. Authentication & Authorization
- Complete user management system
- JWT-based authentication
- Role-based access control
- Secure password storage
- Token refresh mechanism
- Registration and login workflows

### 5. Database Integration
- JPA/Hibernate ORM
- MySQL production database
- H2 development database
- Database schema management
- Connection pooling with HikariCP

## Configuration Details

### Database Configuration (Auth Service):
```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/ecommerce_app
    username: root
    password: root@123
    driver-class-name: com.mysql.cj.jdbc.Driver
```

### JWT Configuration:
```yaml
jwt:
  secret: [Base64 encoded secret key]
  expiration: 86400000    # 24 hours
  refreshExpirationMs: 604800000  # 7 days
```

### Service Ports:
- Discovery Server: 8761
- Config Server: 8888
- API Gateway: 8080
- Auth Service: 8081

## Build and Deployment

### Maven Commands:
```bash
# Build all modules
mvn clean compile

# Package all services
mvn clean package

# Run individual services
java -jar target/[service-name]-1.0.0.jar
```

### Service Startup Order:
1. Discovery Server (8761)
2. Config Server (8888)
3. Auth Service (8081)
4. API Gateway (8080)

## API Documentation

### Authentication Endpoints:

#### User Registration
```http
POST /uaa/api/auth/register
Content-Type: application/json

{
  "username": "john_doe",
  "password": "securePassword123"
}
```

#### User Login
```http
POST /uaa/api/auth/login
Content-Type: application/json

{
  "username": "john_doe",
  "password": "securePassword123"
}
```

#### Token Refresh
```http
POST /uaa/api/auth/refresh-token
Content-Type: application/json

{
  "refreshToken": "your-refresh-token-here"
}
```

## Security Implementation

### JWT Token Structure:
- **Header:** Algorithm and token type
- **Payload:** User details, roles, expiration
- **Signature:** HMAC SHA256 with secret key

### Password Security:
- BCrypt hashing with configurable strength
- Secure random salt generation
- Password validation rules

### Role-Based Access:
- **USER:** Basic user permissions
- **ADMIN:** Administrative permissions
- Method-level security annotations
- Role hierarchy support

## Development Guidelines

### Code Organization:
- **Controllers:** REST endpoint definitions
- **Services:** Business logic implementation
- **Repositories:** Data access layer
- **DTOs:** Data transfer objects for API
- **Entities:** JPA entity mappings
- **Config:** Configuration classes
- **Security:** JWT and security utilities
- **Exceptions:** Custom exception handling

### Best Practices Implemented:
- Separation of concerns
- Interface-based service design
- Exception handling with global handlers
- Input validation
- Secure configuration management
- Comprehensive logging
- Documentation and comments

## Current Limitations & Future Enhancements

### Current State:
- Basic microservices infrastructure is complete
- Authentication service is fully functional
- Service discovery and configuration management working
- API Gateway routing implemented

### Recommended Next Steps:
1. **Product Service** - Product catalog management
2. **Order Service** - Order processing and management
3. **Payment Service** - Payment processing integration
4. **Inventory Service** - Stock management
5. **User Service** - Extended user profile management
6. **Notification Service** - Email/SMS notifications
7. **Cart Service** - Shopping cart functionality

### Infrastructure Enhancements:
1. **Monitoring & Observability:**
   - Distributed tracing (Zipkin/Jaeger)
   - Metrics collection (Micrometer/Prometheus)
   - Centralized logging (ELK Stack)
   - Health checks and monitoring dashboards

2. **Resilience Patterns:**
   - Circuit breakers (Resilience4j)
   - Retry mechanisms
   - Bulkhead pattern
   - Timeout configurations

3. **Security Enhancements:**
   - OAuth2/OpenID Connect integration
   - API rate limiting
   - CORS configuration
   - Security headers

4. **Data Management:**
   - Database per service pattern
   - Event sourcing
   - CQRS implementation
   - Data consistency patterns

5. **Deployment & DevOps:**
   - Docker containerization
   - Kubernetes orchestration
   - CI/CD pipeline setup
   - Environment-specific configurations

## Troubleshooting

### Common Issues:
1. **Service Registration Failures:** Check Eureka server status and network connectivity
2. **Configuration Loading Issues:** Verify config server accessibility and file paths
3. **JWT Token Errors:** Check secret key configuration and token expiration
4. **Database Connection Issues:** Verify MySQL server status and credentials

### Logging Configuration:
- Enable DEBUG logging for Spring Cloud Gateway
- Spring Security debug logging
- Custom application logging levels

## Contact & Support

For questions about this project architecture or implementation details, refer to the comprehensive code documentation and comments within each service.

---

**Note:** This documentation represents the current state of the project as of July 7, 2025. The project provides a solid foundation for building a complete e-commerce platform with additional business services.
