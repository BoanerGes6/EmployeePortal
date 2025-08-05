package com.example.demo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import com.example.demo.model.deactivateEmployee;
import com.example.demo.model.newEmployee;
import com.example.demo.repositories.newEmployeeRepository;

@Service
public class newEmployeeService {
	
	@Autowired
	private newEmployeeRepository newEmployeeRepo;
	
	public ResponseEntity<newEmployee> saveNewEmployee(newEmployee employee) {
		
		if (employee.getName() == null || employee.getName().isEmpty()
				|| employee.getEmployeeID() == null || employee.getEmployeeID().isEmpty()
				|| employee.getMobileNumber() <= 0 || employee.getBasicSalary() <= 0
				|| employee.getMedicalExpence() <= 0 || employee.getDepartment() == null
				|| employee.getDepartment().isEmpty() || employee.getDepartment().equals("select")
				|| employee.getDate() <= 0 || employee.getDate() > 31 || employee.getMonth() > 12
				|| employee.getMonth() <= 0 || employee.getYear() <= 0
				|| employee.getArea() == null || employee.getArea().isEmpty()
				|| employee.getCity() == null || employee.getCity().isEmpty()
				|| employee.getDistrict() == null || employee.getDistrict().isEmpty()
				|| employee.getState() == null || employee.getState().isEmpty()
				|| employee.getPincode() <= 0) {
				
			return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(null);
		}
		
		int pay = employee.getBasicSalary() + employee.getMedicalExpence();
		employee.setTotalPay(pay);
		newEmployee saved = newEmployeeRepo.save(employee);
		
		return ResponseEntity.status(HttpStatus.CREATED).body(saved);
	}

	public List<deactivateEmployee> getEmployeeSummaries() {
		return newEmployeeRepo.fetchEmployeeSummaries();
	}
	
	public ResponseEntity<List<deactivateEmployee>> getSearchEmployee(String query) {
		List<deactivateEmployee> collectEmp;	
		
		if (newEmployeeRepo.existsByEmployeeID(query)) {
			deactivateEmployee emp = newEmployeeRepo.fetchByEmployeeID(query);
			collectEmp = emp != null ? List.of(emp) : List.of();
		} else {
			collectEmp = newEmployeeRepo.fetchByNameContainingIgnoreCase(query);
		}
		System.out.println(collectEmp);
		return collectEmp.isEmpty() ?
				ResponseEntity.status(HttpStatus.NOT_FOUND).body(collectEmp)
				: ResponseEntity.ok(collectEmp);
	}
}
