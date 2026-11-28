package com.demo.ecommerce.auth.internal.service;

import com.demo.ecommerce.auth.internal.repository.UserRepositoty;
import com.demo.ecommerce.auth.internal.repository.entity.UserEntity;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor  
public class UserService implements UserDetailsService {

    private final UserRepositoty repositoty;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        UserEntity result = repositoty.findByPhoneWithRoles(username).orElse(null);
        return new CustomUserDetail(result);
    }

}
