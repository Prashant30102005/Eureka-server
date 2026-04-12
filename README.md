# Eureka Service - Project Overview

## Overview
The Eureka Service is a critical component of the EmployeeManagement microservices architecture, serving as the service discovery server. It enables automatic registration and discovery of microservices within the system, allowing services to find and communicate with each other dynamically.

## Purpose
In a microservices architecture, services need to locate each other to communicate. The Eureka Service acts as a registry where all microservices register themselves upon startup. Other services can then query this registry to discover available instances of services they need to interact with.

## Key Features
- **Service Registration**: Microservices automatically register with Eureka when they start up
- **Service Discovery**: Services can discover other services through Eureka's REST API
- **Health Monitoring**: Eureka monitors the health of registered services and removes unhealthy instances
- **Load Balancing**: Integrates with client-side load balancers like Ribbon
- **High Availability**: Supports peer-to-peer replication for fault tolerance

## Technologies Used
- **Spring Boot**: Framework for building the application
- **Spring Cloud Netflix Eureka**: Service discovery server implementation
- **Java 21**: Programming language
- **Maven**: Build tool
- **Docker**: Containerization

## Configuration
The service is configured through `application.properties`:

```properties
spring.application.name=eureka
server.port=8761

eureka.client.register-with-eureka=false
eureka.client.fetch-registry=false

eureka.instance.hostname=${RENDER_EXTERNAL_HOSTNAME}
eureka.client.service-url.defaultZone=https://${RENDER_EXTERNAL_HOSTNAME}/eureka
```

**Key Configuration Notes:**
- Runs on port 8761 (standard Eureka port)
- Configured as a server (doesn't register with itself)
- Environment variable `RENDER_EXTERNAL_HOSTNAME` is used for deployment on Render platform

## Dependencies
- **spring-boot-starter-webmvc**: Web framework
- **spring-cloud-starter-netflix-eureka-server**: Eureka server functionality

## Integration with Other Services
The Eureka Service is used by all other microservices in the EmployeeManagement system:
- **API-GATEWAY**: Uses Eureka for service discovery to route requests
- **EMPLOYEE**: Registers with Eureka for discovery
- **ADDRESS**: Registers with Eureka for discovery
- **AUTH**: Registers with Eureka for discovery





### Docker
1. Build the JAR: `./mvnw clean package`
2. Build Docker image: `docker build -t eureka-service .`
3. Run container: `docker run -p 8761:8761 eureka-service`


## Architecture Role
```
[API-GATEWAY] → [Eureka Service] ← [EMPLOYEE Service]
                                    ← [ADDRESS Service]
                                    ← [AUTH Service]
```

The API Gateway uses Eureka to discover and route to backend services, while all services register themselves with Eureka for automatic discovery.

## Monitoring
The Eureka dashboard provides real-time information about:
- Registered services and their instances
- Service health status
- Registration timestamps
- Service metadata

This overview ensures that developers understand the critical role of the Eureka Service in maintaining service connectivity within the EmployeeManagement microservices ecosystem.