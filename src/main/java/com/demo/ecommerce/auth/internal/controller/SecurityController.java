package com.demo.ecommerce.auth.internal.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;


@Controller 
public class SecurityController {
    
    @GetMapping
    public ResponseEntity<?> getMethodName() {
        return ResponseEntity.ok("Hello world!");
    }
    
}
