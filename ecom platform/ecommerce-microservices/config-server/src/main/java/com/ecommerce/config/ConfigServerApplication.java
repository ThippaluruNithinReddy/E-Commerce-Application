package com.ecommerce.config;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.cloud.config.server.EnableConfigServer;

/**
 * Configuration Server Application for E-commerce Microservices Platform.
 * 
 * <p>This application provides centralized configuration management for all
 * microservices in the platform using Spring Cloud Config Server. It serves
 * configuration properties from a central location, enabling dynamic configuration
 * updates without service restarts.</p>
 * 
 * <p>Key Features:</p>
 * <ul>
 *   <li>Centralized configuration management</li>
 *   <li>Environment-specific configurations</li>
 *   <li>Dynamic configuration refresh</li>
 *   <li>Configuration versioning and history</li>
 *   <li>Secure property encryption</li>
 * </ul>
 * 
 * <p>Default Configuration:</p>
 * <ul>
 *   <li>Port: 8888</li>
 *   <li>Discovery Client: Enabled for service registration</li>
 *   <li>Config Location: classpath:/shared-config/</li>
 * </ul>
 * 
 * <p>Supported Configuration Sources:</p>
 * <ul>
 *   <li>Local file system</li>
 *   <li>Classpath resources</li>
 *   <li>Git repositories (future enhancement)</li>
 *   <li>Environment variables</li>
 * </ul>
 * 
 * <p>Integration:</p>
 * <ul>
 *   <li>All microservices connect to this server for configuration</li>
 *   <li>Registers itself with Discovery Server</li>
 *   <li>Supports profile-based configurations</li>
 *   <li>Enables configuration refresh via Spring Cloud Bus</li>
 * </ul>
 * 
 * @author TNR
 * @version 1.0.0
 * @since 2025-07-07
 * @see org.springframework.cloud.config.server.EnableConfigServer
 * @see org.springframework.cloud.client.discovery.EnableDiscoveryClient
 */
@SpringBootApplication
@EnableConfigServer
@EnableDiscoveryClient
public class ConfigServerApplication {
    
    /**
     * Main method to start the Configuration Server application.
     * 
     * <p>This starts the Spring Cloud Config Server which will be available on port 8888
     * by default. Once started, other microservices can retrieve their configuration
     * from this central server based on their application name and active profiles.</p>
     * 
     * <p>The server also registers itself with the Discovery Server to enable
     * service-to-service communication and monitoring.</p>
     * 
     * @param args command line arguments
     */
    public static void main(String[] args) {
        SpringApplication.run(ConfigServerApplication.class, args);
    }
}
