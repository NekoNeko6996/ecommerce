package com.demo.ecommerce.auth.internal.controller;

import com.demo.ecommerce.auth.LoginDTO;
import com.demo.ecommerce.auth.RegisterDTO;
import com.demo.ecommerce.auth.internal.service.AuthService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.context.SecurityContextRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;







@Controller 
@RequestMapping("/auth")
@RequiredArgsConstructor 
public class AuthController {
    
    private final AuthService service;
    private final SecurityContextRepository securityContextRepository;

    @GetMapping("/index")
    public String index() {
        return "auth/index";
    }
    

    @GetMapping("/login")
    public String login(Model model) {

        model.addAttribute("loginDTO", new LoginDTO(null, null));

        return "auth/login";
    }
    
    @PostMapping("/login")
    public String login(
        @Valid @ModelAttribute LoginDTO dto, 
        BindingResult result, 
        HttpServletRequest request,
        HttpServletResponse response
    ) {
        UserDetails userDetails = service.login(dto.getPhone(), dto.getPassword());

        // grant auth
        Authentication authentication = UsernamePasswordAuthenticationToken.authenticated(
            userDetails, 
            null, 
            userDetails.getAuthorities()
        );
        
        SecurityContext context = SecurityContextHolder.createEmptyContext();
        context.setAuthentication(authentication);
        SecurityContextHolder.setContext(context);

        securityContextRepository.saveContext(context, request, response);

        return "auth/index";
    }
    
    @GetMapping("/register")
    public String register(Model model) {

        model.addAttribute(
            "registerDTO", 
            new RegisterDTO(null, null, null, null)
        );

        return "auth/register";
    }
    
    @PostMapping("/register")
    public String register(
        @Valid @ModelAttribute RegisterDTO dto, 
        BindingResult result, 
        HttpServletRequest request,
        HttpServletResponse response
    ) {

        if(result.hasErrors()) {
            return "auth/register";
        }

        UserDetails userDetails = service.register(
            dto.getPhone(),
            dto.getEmail(), 
            dto.getFullname(), 
            dto.getPassword()
        );
        
        // grant auth
        Authentication authentication = UsernamePasswordAuthenticationToken.authenticated(
            userDetails, 
            null, 
            userDetails.getAuthorities()
        );

        SecurityContext context = SecurityContextHolder.createEmptyContext();
        context.setAuthentication(authentication);
        SecurityContextHolder.setContext(context);
        securityContextRepository.saveContext(context, request, response);

        return "auth/index";
    }
    
}
