<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Administrator/New Employee</title>
<link rel="stylesheet" href="css/navBar.css">
<link rel="stylesheet" href="css/dashboard.css">
<link rel="stylesheet" href="css/newEmployee.css">
</head>
<body>
	<nav class="navContainer">
		<div class="theme">
			<label>Theme: </label>
			<label class="switch">
				<input type="checkbox" id="toggleButton">
				<span class="slider"></span>
			</label>
		</div>
		<div class="profile-password-container">
			<div>
				<label>Profile</label>
			</div>	
			<div>
				<label>Change Password/ Log out</label>
			</div>
		</div>
	</nav>
	<div class="container">
		<div class="listContainer">
			<button type="button" class="defaultBtn" onclick="window.location.href='/Admin';">Home</button>
			<button type="button" class="defaultBtn" onclick="window.location.href='/AllEmployees';">All Employees</button>
			<button type="button" class="defaultBtn" onclick="window.location.href='/NewEmployee';">new Employee</button>
			<button type="button" class="defaultBtn" onclick="window.location.href='/DeactivateEmployee';">Deactivate Employee</button>
			<button type="button" class="defaultBtn" onclick="window.location.href='/UpdateEmployeeInfo';">Update Employee info</button>
			<button type="button" class="defaultBtn" onclick="window.location.href='/AttandanceUpdate';">Attandance Update</button>
			<button type="button" class="defaultBtn" onclick="window.location.href='/LeaveApproval';">Leave Approval</button>
			<button type="button" class="defaultBtn" onclick="window.location.href='/WFHApproval';">Work from home Approval</button>
		</div>
		<div class="dashBoardContainer">
			<form id="submitNewEmployee">
				<div class="addNewEmployeeContainer">
					<div class="newLbl">Employee</div>
					<div class="innerContainer">
						<div>
							<label>Employee Name:</label>
							<input type="text" class="name" id="NewEmpName" >
						</div>
						<div>
							<label>Employee ID:</label>
							<input type="text" class="EmpId" id="EmpId">
						</div>
						<div>
							<label>Mobile Number:</label>
							<input type="text" class="mobileNum" id="mobileNumber">
						</div>
						<div>
							<label>Basic Salary:</label>
							<input type="text" class="basicSalary" id="basicSalary">
						</div>
						<div>
							<label>Medical Expense:</label>
							<input type="text" class="medicalExpence" id="medicalExpence">
						</div>
						<div>
							<label>Department:</label>
							<select class="department" id="department">
								<option value="select">select</option>
								<option value="Assistant Programmer">Assistant Programmer</option>
								<option value="Programmer">Programmer</option>
								<option value="Programming TeamLeader">Programming Team Leader</option>
								<option value="Assistant Tech">Assistant Technical</option>
								<option value="Techical">Technical</option>
								<option value="Technical TeamLeader">Technical Team Leader</option>
								<option value="Manager">Manager</option>
							</select>
						</div>
						<div>
							<label>Join Date:</label>
							<input type="text" id="date" class="date" maxlength="2" oninput="moveToNext(this, 'month')">
							<label>/</label>
							<input type="text" id="month" class="month" maxlength="2" oninput="moveToNext(this, 'year')">	
							<label>/</label>
							<input type="text" id="year" class="year" maxlength="4">	
						</div>
						<div>
							<label>Area:</label>
							<input type="text" id="area" class="area">
						</div>
						<div>
							<label>City:</label>
							<input type="text" id="city" class="city">
						</div>
						<div>
							<label>District:</label>
							<input type="text" id="district" class="district">
						</div>
						<div>
							<label>State:</label>
							<input type="text" id="state" class="state">
						</div>
						<div>
							<label>Pin Code:</label>
							<input type="text" id="pincode" class="pinCode">
						</div>
					</div>
					<button type="submit" class="defaultBtn updateBtn">Update</button>
				</div>
			</form>
		</div>
	</div>
	<script type="text/javascript" src="js/newEmployee.js"></script>
</body>
</html>