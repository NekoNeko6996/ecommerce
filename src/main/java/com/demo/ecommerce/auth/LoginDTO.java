package com.demo.ecommerce.auth;

import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.hibernate.validator.constraints.Length;

@AllArgsConstructor 
@Getter 
public class LoginDTO {

    @NotBlank
    @Length(max = 15, min = 5)
    private String phone;

    @NotBlank 
    private String password;
}
