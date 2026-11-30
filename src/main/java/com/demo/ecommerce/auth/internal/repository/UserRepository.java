package com.demo.ecommerce.auth.internal.repository;

import com.demo.ecommerce.auth.internal.entity.UserEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface UserRepository extends JpaRepository<UserEntity, Long> {

    @Query(
        """
        SELECT DISTINCT u FROM UserEntity u
        LEFT JOIN FETCH u.roles
        WHERE u.phone = :phone
        """)
    Optional<UserEntity> findByPhoneWithRoles(@Param("phone") String phone);
}
