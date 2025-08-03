package com.example.demo.controllers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.model.newEmployee;
import com.example.demo.service.newEmployeeService;

@RestController
@RequestMapping("/data")
public class restController {

	@Autowired
	private newEmployeeService newEmpService;
	
	@PostMapping("/newEmployee")
	public ResponseEntity<newEmployee> putNewEmployee(@RequestBody newEmployee employee) { // gets the new employee from the front-end
	
		return newEmpService.saveNewEmployee(employee);
	}
	
}
