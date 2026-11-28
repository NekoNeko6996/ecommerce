package com.demo.ecommerce.product.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;


@Controller 
@RequestMapping("/product")
@RequiredArgsConstructor 
public class ProductController {

    @GetMapping
    public String info(Model model) {
        return "product/info";
    }
    
}
