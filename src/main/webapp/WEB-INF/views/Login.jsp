<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee portal Login</title>
<link rel="stylesheet" href="css/login.css">
</head>
<body>
	<form>
		<div class="container">
			<label class="lbl">Employee Portal</label>
			<div class="login">
				<div>
					<label>Employee ID:</label>
					<input type="text" id="userID" class="user-id">
				</div>
				<div>
					<label>Password:</label>
					<input type="password" id="password" class="password">
				</div>
				<button type="submit" class="submitButton">login</button>
			</div>
			<div class="forgetPassword">
				<p>Forgot password?</p>
			</div>
		</div>
	</form>
</body>
</html>