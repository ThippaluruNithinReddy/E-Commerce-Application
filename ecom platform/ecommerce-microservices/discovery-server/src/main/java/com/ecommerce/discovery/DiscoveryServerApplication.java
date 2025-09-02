package com.ecommerce.discovery;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.netflix.eureka.server.EnableEurekaServer;

/**
 * Discovery Server Application for E-commerce Microservices Platform.
 * 
 * <p>This application provides service discovery capabilities using Netflix Eureka
 * Server. It serves as a central registry where all microservices in the platform
 * can register themselves and discover other services for inter-service communication.</p>
 * 
 * <p>Key Features:</p>
 * <ul>
 *   <li>Service registration and discovery</li>
 *   <li>Health monitoring of registered services</li>
 *   <li>Load balancing support</li>
 *   <li>Automatic service deregistration</li>
 *   <li>Web-based dashboard for service monitoring</li>
 * </ul>
 * 
 * <p>Default Configuration:</p>
 * <ul>
 *   <li>Port: 8761</li>
 *   <li>Dashboard: http://localhost:8761</li>
 *   <li>Eureka URL: http://localhost:8761/eureka</li>
 * </ul>
 * 
 * <p>Integration:</p>
 * <ul>
 *   <li>All microservices register with this server</li>
 *   <li>API Gateway uses this for service discovery</li>
 *   <li>Enables automatic load balancing</li>
 *   <li>Provides health check capabilities</li>
 * </ul>
 * 
 * @author TNR
 * @version 1.0.0
 * @since 2025-07-07
 * @see org.springframework.cloud.netflix.eureka.server.EnableEurekaServer
 */
@SpringBootApplication
@EnableEurekaServer
public class DiscoveryServerApplication {
    
    /**
     * Main method to start the Discovery Server application.
     * 
     * <p>This starts the Netflix Eureka Server which will be available on port 8761
     * by default. Once started, other microservices can register with this server
     * and discover each other through the service registry.</p>
     * 
     * @param args command line arguments
     */
    public static void main(String[] args) {
        SpringApplication.run(DiscoveryServerApplication.class, args);
    }
}
