package com.example.demo.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class apkController {

	@GetMapping("/DashBoard")
	public String dashBoard() {		
		return "DashBoard";
	}
	
	@GetMapping("/Login")
	public String Login() {
		return "Login";
	}
	
	@GetMapping("/Admin")
	public String Admin() {
		return "Admin";
	}
	
	@GetMapping("/NewEmployee")
	public String NewEmployee() {
		return "NewEmployee";
	}
	
	@GetMapping("/DeactivateEmployee")
	public String deactivateEmployee() {
		return "DeactivateEmployee";
	}
}
