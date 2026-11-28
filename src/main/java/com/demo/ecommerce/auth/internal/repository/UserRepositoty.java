package com.demo.ecommerce.auth.internal.repository;

import com.demo.ecommerce.auth.internal.repository.entity.UserEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.Optional;

public interface UserRepositoty extends JpaRepository<UserEntity, Long> {

    @Query(
        """
        SELECT DISTINCT u FROM UserEntity u
        LEFT JOIN FETCH u.userRoles ur
        LEFT JOIN FETCH ur.role r
        WHERE u.phone = :phone
            AND u.detetedAt IS NULL
            AND (r.id IS NULL OR r.deletedAt IS NULL)
        """)
    Optional<UserEntity> findByPhoneWithRoles(@Param("phone") String phone);
}
