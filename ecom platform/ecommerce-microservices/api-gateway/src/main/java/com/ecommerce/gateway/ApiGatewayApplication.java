package com.ecommerce.gateway;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.cloud.client.loadbalancer.LoadBalanced;
import org.springframework.context.annotation.Bean;
import org.springframework.web.reactive.function.client.WebClient;

/**
 * API Gateway Application for E-commerce Microservices Platform.
 * 
 * <p>This application serves as the single entry point for all client requests in the
 * e-commerce microservices architecture. It provides request routing, load balancing,
 * and cross-cutting concerns such as authentication, authorization, and rate limiting.</p>
 * 
 * <p>Key Features:</p>
 * <ul>
 *   <li>Request routing to appropriate microservices</li>
 *   <li>Service discovery integration with Netflix Eureka</li>
 *   <li>Client-side load balancing</li>
 *   <li>Reactive, non-blocking I/O with Spring WebFlux</li>
 * </ul>
 * 
 * <p>Default Configuration:</p>
 * <ul>
 *   <li>Port: 8080</li>
 *   <li>Discovery Server: http://localhost:8761/eureka</li>
 *   <li>Config Server: http://localhost:8888 (optional)</li>
 * </ul>
 * 
 * @author TNR
 * @version 1.0.0
 * @since 2025-07-07
 */
@SpringBootApplication
@EnableDiscoveryClient
public class ApiGatewayApplication {
    
    /**
     * Main method to start the API Gateway application.
     * 
     * @param args command line arguments
     */
    public static void main(String[] args) {
        SpringApplication.run(ApiGatewayApplication.class, args);
    }
    
    /**
     * Creates a load-balanced WebClient builder bean for service-to-service communication.
     * 
     * <p>This WebClient builder is configured with load balancing capabilities,
     * allowing it to automatically distribute requests across multiple instances
     * of the same service registered in the service discovery server.</p>
     * 
     * <p>The @LoadBalanced annotation enables:</p>
     * <ul>
     *   <li>Service discovery integration</li>
     *   <li>Client-side load balancing</li>
     *   <li>Automatic failover to healthy instances</li>
     * </ul>
     * 
     * @return a load-balanced WebClient.Builder instance
     */
    @Bean
    @LoadBalanced
    public WebClient.Builder webClientBuilder() {
        return WebClient.builder();
    }
}
