package com.demo.ecommerce.auth.internal.service;

import com.demo.ecommerce.auth.internal.repository.entity.UserEntity;
import org.jspecify.annotations.Nullable;
import org.springframework.security.core.CredentialsContainer;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.List;
import java.util.stream.Collectors;

public class CustomUserDetail implements  UserDetails, CredentialsContainer {

    private String username;
    private String password;
    private List<GrantedAuthority> authorities;

    public CustomUserDetail(UserEntity user) {
        this.username = user.getPhone();
        this.password = user.getHash();

        /**
         * Chuyển đổi UserRole -> RoleE -> Role(name)
         */
        this.authorities = user.getUserRoles().stream()
            .map(ur -> ur.getRole().getRole())
            .map(SimpleGrantedAuthority::new)
            .collect(Collectors.toList());
    }

    @Override
    public void eraseCredentials() {
        this.password = null;
    }

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        return authorities;
    }

    @Override
    public @Nullable String getPassword() {
        return this.password;
    }

    @Override
    public String getUsername() {
        return this.username;
    }

}
