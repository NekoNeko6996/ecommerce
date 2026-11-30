package com.demo.ecommerce.auth;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import lombok.AllArgsConstructor;
import lombok.Getter;
import org.hibernate.validator.constraints.Length;

@AllArgsConstructor 
@Getter 
public class RegisterDTO {

    @NotBlank
    @Length(max = 15, min = 5)
    private String phone;

    @Email
    @NotBlank 
    private String email;

    @NotBlank
    @Length(max = 100)
    private String fullname;

    @NotBlank
    private String password;
}
