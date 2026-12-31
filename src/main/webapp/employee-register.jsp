<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Register Employee</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ"
	crossorigin="anonymous">
<style>
:root {
	--apple-bg: #ffffff;
	--apple-text: #1d1d1f;
	--apple-secondary: #86868b;
	--apple-border: #d2d2d7;
	--apple-input-bg: #ffffff;
	--apple-blue: #0071e3;
	--apple-blue-hover: #0077ed;
	--apple-red: #d70015;
	--apple-red-bg: #fff2f2;
	--apple-red-border: rgba(215, 0, 21, 0.16);
}

body {
	background-color: var(--apple-bg);
	color: var(--apple-text);
	font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text",
		"SF Pro Display", "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
	-webkit-font-smoothing: antialiased;
	margin: 0;
}

.register-wrapper {
	min-height: calc(100vh - 64px);
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 48px 20px;
}

.register-card {
	width: 100%;
	max-width: 460px;
	background: #ffffff;
	border: 1px solid rgba(0, 0, 0, 0.08);
	border-radius: 24px;
	padding: 44px 40px;
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.04);
}

.register-header {
	text-align: center;
	margin-bottom: 32px;
}

.register-title {
	font-size: 1.85rem;
	font-weight: 600;
	letter-spacing: -0.025em;
	color: var(--apple-text);
	margin: 0 0 6px 0;
}

.register-subtitle {
	font-size: 0.95rem;
	color: var(--apple-secondary);
	margin: 0;
}

.apple-alert {
	background-color: var(--apple-red-bg);
	color: var(--apple-red);
	border: 1px solid var(--apple-red-border);
	border-radius: 14px;
	padding: 12px 16px;
	font-size: 0.875rem;
	font-weight: 500;
	text-align: center;
	margin-bottom: 24px;
}

.apple-field {
	margin-bottom: 18px;
}

.apple-label {
	display: block;
	font-size: 0.8rem;
	font-weight: 500;
	color: var(--apple-text);
	margin-bottom: 6px;
	padding-left: 2px;
}

.apple-input {
	width: 100%;
	height: 48px;
	padding: 0 16px;
	font-size: 0.95rem;
	color: var(--apple-text);
	background-color: var(--apple-input-bg);
	border: 1px solid var(--apple-border);
	border-radius: 12px;
	outline: none;
	transition: border-color 0.2s ease, box-shadow 0.2s ease;
}

.apple-input::placeholder {
	color: #a1a1a6;
}

.apple-input:hover {
	border-color: #b0b0b5;
}

.apple-input:focus {
	border-color: var(--apple-blue);
	box-shadow: 0 0 0 4px rgba(0, 113, 227, 0.14);
}

.apple-submit-btn {
	width: 100%;
	height: 48px;
	margin-top: 12px;
	background-color: var(--apple-blue);
	color: #ffffff;
	border: none;
	border-radius: 999px;
	font-size: 0.95rem;
	font-weight: 500;
	letter-spacing: -0.01em;
	cursor: pointer;
	transition: background-color 0.2s ease, transform 0.1s ease;
}

.apple-submit-btn:hover {
	background-color: var(--apple-blue-hover);
}

.apple-submit-btn:active {
	transform: scale(0.99);
}

.register-footer {
	text-align: center;
	margin-top: 20px;
}

.register-footer a {
	font-size: 0.875rem;
	color: var(--apple-blue);
	text-decoration: none;
}

.register-footer a:hover {
	text-decoration: underline;
}

@media ( max-width : 480px) {
	.register-card {
		padding: 32px 24px;
		border: none;
		box-shadow: none;
	}
}
</style>
</head>
<body>
	<%@ include file="navbar.jsp"%>

	<div class="register-wrapper">
		<div class="register-card">
			<div class="register-header">
				<h1 class="register-title">Add Employee</h1>
				<p class="register-subtitle">Enter employee details to create a
					record.</p>
			</div>

			<%
			String message = (String) request.getAttribute("message");
			if (message != null && !message.isEmpty()) {
			%>
			<div class="apple-alert" role="alert">
				<%=message%>
			</div>
			<%
			}
			%>

			<form action="employee" method="post">
				<div class="apple-field">
					<label for="name" class="apple-label">Full Name</label> <input
						type="text" id="name" class="apple-input"
						placeholder="e.g. Aarav Sharma" name="name" required>
				</div>

				<div class="apple-field">
					<label for="email" class="apple-label">Email Address</label> <input
						type="email" id="email" class="apple-input"
						placeholder="name@company.com" name="email" required>
				</div>

				<div class="apple-field">
					<label for="department" class="apple-label">Department</label> <input
						type="text" id="department" class="apple-input"
						placeholder="e.g. Engineering" name="department" required>
				</div>

				<div class="apple-field">
					<label for="salary" class="apple-label">Salary</label> <input
						type="number" id="salary" class="apple-input"
						placeholder="e.g. 75000" name="salary" step="any" min="0" required>
				</div>

				<button type="submit" class="apple-submit-btn">Register
					Employee</button>
			</form>

			<div class="register-footer">
				<a href="employee">View all employees &rarr;</a>
			</div>
		</div>
	</div>

	<script type="module"
		src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-+PW0IDVGGwmpaBQvcXY+W0BcpHpITFB3dSfSoGvDdHtLbrLpSbpGcvtQRM/BJpz+"
		crossorigin="anonymous"></script>
</body>
</html>