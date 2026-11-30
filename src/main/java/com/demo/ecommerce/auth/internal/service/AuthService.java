package com.demo.ecommerce.auth.internal.service;

import com.demo.ecommerce.auth.internal.entity.RoleEnum;
import com.demo.ecommerce.auth.internal.entity.UserEntity;
import com.demo.ecommerce.auth.internal.entity.UserStatusEnum;
import com.demo.ecommerce.auth.internal.repository.RoleRepository;
import com.demo.ecommerce.auth.internal.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.DisabledException;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;


@Service 
@RequiredArgsConstructor 
public class AuthService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    @Transactional 
    public UserDetails register(String phone, String email, String fullname, String password) throws IllegalArgumentException {

        String hash = passwordEncoder.encode(password);
        
        UserEntity newUser = new UserEntity();
        newUser.setEmail(email);
        newUser.setPhone(phone);
        newUser.setFullName(fullname);
        newUser.setHash(hash);
        newUser.addRole(roleRepository.findByRole(RoleEnum.USER).orElseThrow(() -> new IllegalArgumentException("Role not found")));

        // save
        return new CustomUserDetail(userRepository.save(newUser));
    }

    @Transactional(readOnly = true)
    public UserDetails login(String phone, String password) {

        UserEntity user = userRepository.findByPhoneWithRoles(phone).orElseThrow(() -> new BadCredentialsException("Phone or password is not true."));
        
        if(user.getStatus() == UserStatusEnum.BANNED || user.getStatus() == UserStatusEnum.DELETED) {
            throw new DisabledException("Account is banned.");
        }

        if(!passwordEncoder.matches(password, user.getHash())) {
            throw new BadCredentialsException("Phone or password is not true.");
        }

        return new CustomUserDetail(user);
    }
}
