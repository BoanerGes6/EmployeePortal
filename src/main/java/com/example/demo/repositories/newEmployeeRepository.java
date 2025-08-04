package com.example.demo.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.example.demo.model.deactivateEmployee;
import com.example.demo.model.newEmployee;

public interface newEmployeeRepository extends JpaRepository<newEmployee, String>{

	@Query("SELECT new com.example.demo.model.deactivateEmployee(e.name, e.employeeID, e.department, e.basicSalary, e.medicalExpence, e.date, e.month, e.year) FROM newEmployee e")
	List<deactivateEmployee> fetchEmployeeSummaries();
}
