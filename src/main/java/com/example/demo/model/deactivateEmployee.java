package com.example.demo.model;

public class deactivateEmployee {

	private String name;
	private String employeeID;
	private String department;
	private int basicSalary;
	private int medicalExpence;
	private int date;
	private int month;
	private int year;
	
	public deactivateEmployee(String name, String employeeID, String department, int basicSalary, int medicalExpence,
			int date, int month, int year) {
		super();
		this.name = name;
		this.employeeID = employeeID;
		this.department = department;
		this.basicSalary = basicSalary;
		this.medicalExpence = medicalExpence;
		this.date = date;
		this.month = month;
		this.year = year;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmployeeID() {
		return employeeID;
	}
	public void setEmployeeID(String employeeID) {
		this.employeeID = employeeID;
	}
	public String getDepartment() {
		return department;
	}
	public void setDepartment(String department) {
		this.department = department;
	}
	public int getBasicSalary() {
		return basicSalary;
	}
	public void setBasicSalary(int basicSalary) {
		this.basicSalary = basicSalary;
	}
	public int getMedicalExpence() {
		return medicalExpence;
	}
	public void setMedicalExpence(int medicalExpence) {
		this.medicalExpence = medicalExpence;
	}
	public int getDate() {
		return date;
	}
	public void setDate(int date) {
		this.date = date;
	}
	public int getMonth() {
		return month;
	}
	public void setMonth(int month) {
		this.month = month;
	}
	public int getYear() {
		return year;
	}
	public void setYear(int year) {
		this.year = year;
	}	
}
