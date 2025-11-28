package com.giito.render_boot;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {
    @GetMapping("/hello")
    public String hello() {
        return "Hello, Render!";
    }

    @GetMapping("/hello2")
    public String hello2() {
        return "Hello, Render!2";
    }
}