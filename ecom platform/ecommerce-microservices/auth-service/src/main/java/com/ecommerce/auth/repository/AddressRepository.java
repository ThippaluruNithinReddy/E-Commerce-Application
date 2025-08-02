package com.ecommerce.auth.repository;

import com.ecommerce.auth.model.Address;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AddressRepository extends JpaRepository<Address, Long> {
}