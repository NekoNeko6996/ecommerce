package com.demo.ecommerce.auth.internal.service;

import com.demo.ecommerce.auth.internal.entity.UserEntity;
import com.demo.ecommerce.auth.internal.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor  
public class UserService implements UserDetailsService {

    private final UserRepository repositoty;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        UserEntity result = repositoty.findByPhoneWithRoles(username).orElseThrow(() -> new UsernameNotFoundException("User Not found."));
        return new CustomUserDetail(result);
    }

}
