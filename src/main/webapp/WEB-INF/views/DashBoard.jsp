<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Portal Dashboard</title>
<link rel="stylesheet" href="css/navBar.css"> 
<link rel="stylesheet" href="css/dashboard.css"> 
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
	<div class = "container">
		<div class="listContainer">
			<button type="button" class="defaultBtn">Home</button>
			<button type="button" class="defaultBtn">Leave Status</button>
			<button type="button" class="defaultBtn">Attandance</button>
			<button type="button" class="defaultBtn">Salary Status</button>
			<button type="button" class="defaultBtn">Work From Home</button>
		</div>
		<div class="dashBoardContainer">
			<div id="empWlcmName" class="empWlcmName">Welcome</div>
		</div>
	</div>
</body>
</html>