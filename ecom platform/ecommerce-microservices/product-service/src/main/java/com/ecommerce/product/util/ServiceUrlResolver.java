package com.ecommerce.product.util;

import org.springframework.cloud.client.discovery.DiscoveryClient;
import org.springframework.stereotype.Component;

import java.net.URI;

@Component
public class ServiceUrlResolver {

    private final DiscoveryClient discoveryClient;

    public ServiceUrlResolver(DiscoveryClient discoveryClient) {
        this.discoveryClient = discoveryClient;
    }

    public String resolveAuthServerJwkSetUri(String serviceName) {
        return discoveryClient.getInstances(serviceName)
                .stream()
                .findFirst()
                .map(instance -> instance.getUri().toString() + "/auth/.well-known/jwks.json")
                .orElseThrow(() -> new IllegalStateException("Auth server not found via Eureka"));
    }
}