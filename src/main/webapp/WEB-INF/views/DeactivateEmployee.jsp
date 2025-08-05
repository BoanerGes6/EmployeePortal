<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Administrator/Deactivate Employee</title>
<link rel="stylesheet" href="css/navBar.css">
<link rel="stylesheet" href="css/dashboard.css">
<link rel="stylesheet" href="css/deactivateEmployee.css">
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
		<div class = "dashBoardContainer">
			<form id="search">
				<div class="searchContainer">
					<input type="text" id="searchFeild" class="search-feild">
					<button type="submit" class="defaultBtn searchBtn">Search</button>
				</div>
			</form>
			<div class="deactivateEmployeeContainer">
				<table border="1" class="table">
					<thead>
						<tr>
							<td>Employee ID</td>
							<td>Name</td>
							<td>Department</td>
							<td>Join Date</td>
							<td>Salary</td>
							<td>Status</td>
						</tr>
					</thead>
					<tbody id="deactivateTableBody" class="deactivateTableBody">
					</tbody>
				</table>
			</div>
		</div>
	</div>
	<script type="text/javascript" src = "/js/deactivateEmployee.js"></script>
</body>
</html>