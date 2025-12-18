package com.sample.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    // Map both "/" and "" to handle root context
    @GetMapping({"/", ""})
    public String home() {
        return "home";  // returns /WEB-INF/views/home.jsp
    }
}
