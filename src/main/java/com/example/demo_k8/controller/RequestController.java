package com.example.demo_k8.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import lombok.extern.log4j.Log4j2;


@RestController
@Log4j2
@RequestMapping("/request")
public class RequestController {

    @GetMapping("/user")
    public String getUser() {
        log.info("Fetching user information...");
        return new String("Hello World!!!");
    }
    
}
