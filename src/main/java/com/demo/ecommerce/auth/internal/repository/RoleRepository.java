package com.demo.ecommerce.auth.internal.repository;

import com.demo.ecommerce.auth.internal.entity.RoleEntity;
import com.demo.ecommerce.auth.internal.entity.RoleEnum;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface RoleRepository extends JpaRepository<RoleEntity, Long> {

    Optional<RoleEntity> findByRole(RoleEnum role);
}
