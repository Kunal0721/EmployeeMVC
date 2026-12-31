<%@page import="com.employee.model.Employee"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Employees Directory</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ"
	crossorigin="anonymous">
<style>
:root {
	--apple-bg: #f5f5f7;
	--apple-card: #ffffff;
	--apple-text: #1d1d1f;
	--apple-secondary: #86868b;
	--apple-border: rgba(0, 0, 0, 0.06);
	--apple-blue: #0071e3;
	--apple-blue-hover: #0077ed;
	--apple-red: #ff3b30;
	--apple-red-bg: rgba(255, 59, 48, 0.08);
	--apple-blue-bg: rgba(0, 113, 227, 0.08);
}

body {
	background-color: var(--apple-bg);
	color: var(--apple-text);
	font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text",
		"SF Pro Display", "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
	-webkit-font-smoothing: antialiased;
}

.directory-wrapper {
	max-width: 1120px;
	margin: 48px auto;
	padding: 0 24px;
}

.directory-header {
	display: flex;
	justify-content: space-between;
	align-items: flex-end;
	margin-bottom: 24px;
}

.directory-title {
	font-size: 2rem;
	font-weight: 600;
	letter-spacing: -0.025em;
	margin: 0;
	color: var(--apple-text);
}

.directory-subtitle {
	font-size: 0.95rem;
	color: var(--apple-secondary);
	margin: 4px 0 0 0;
}

.apple-card {
	background: var(--apple-card);
	border-radius: 20px;
	border: 1px solid var(--apple-border);
	box-shadow: 0 4px 24px rgba(0, 0, 0, 0.04);
	overflow: hidden;
}

.table-responsive {
	margin: 0;
}

.apple-table {
	width: 100%;
	border-collapse: collapse;
	margin: 0;
}

.apple-table thead th {
	font-size: 0.75rem;
	font-weight: 600;
	text-transform: uppercase;
	letter-spacing: 0.06em;
	color: var(--apple-secondary);
	padding: 16px 24px;
	border-bottom: 1px solid var(--apple-border);
	background-color: rgba(245, 245, 247, 0.5);
	text-align: left;
}

.apple-table tbody td {
	padding: 18px 24px;
	border-bottom: 1px solid var(--apple-border);
	font-size: 0.95rem;
	vertical-align: middle;
	color: var(--apple-text);
}

.apple-table tbody tr:last-child td {
	border-bottom: none;
}

.apple-table tbody tr {
	transition: background-color 0.2s ease;
}

.apple-table tbody tr:hover {
	background-color: #fafafa;
}

.emp-id {
	color: var(--apple-secondary);
	font-variant-numeric: tabular-nums;
	font-weight: 500;
}

.emp-name {
	font-weight: 600;
	color: var(--apple-text);
}

.emp-email {
	color: var(--apple-secondary);
	font-size: 0.9rem;
}

.emp-salary {
	font-variant-numeric: tabular-nums;
	font-weight: 500;
}

.dept-badge {
	display: inline-block;
	padding: 4px 12px;
	border-radius: 999px;
	font-size: 0.8rem;
	font-weight: 500;
	background-color: #f2f2f7;
	color: #3a3a3c;
}

.action-group {
	display: flex;
	gap: 8px;
	justify-content: flex-end;
}

.btn-apple {
	display: inline-flex;
	align-items: center;
	gap: 5px;
	padding: 6px 14px;
	border-radius: 999px;
	font-size: 0.85rem;
	font-weight: 500;
	text-decoration: none;
	border: none;
	transition: all 0.2s ease;
	cursor: pointer;
}

.btn-edit {
	background-color: var(--apple-blue-bg);
	color: var(--apple-blue);
}

.btn-edit:hover {
	background-color: var(--apple-blue);
	color: #ffffff;
}

.btn-delete {
	background-color: var(--apple-red-bg);
	color: var(--apple-red);
}

.btn-delete:hover {
	background-color: var(--apple-red);
	color: #ffffff;
}

.btn-add {
	background-color: var(--apple-blue);
	color: #ffffff;
	padding: 8px 18px;
	border-radius: 999px;
	font-size: 0.9rem;
	font-weight: 500;
	text-decoration: none;
	transition: background-color 0.2s ease;
}

.btn-add:hover {
	background-color: var(--apple-blue-hover);
	color: #ffffff;
}

.empty-state {
	padding: 56px 24px;
	text-align: center;
	color: var(--apple-secondary);
}
</style>
</head>
<body>
	<%@ include file="navbar.jsp"%>

	<%
	List<Employee> list = (List<Employee>) request.getAttribute("List");
	int count = (list != null) ? list.size() : 0;
	%>

	<div class="directory-wrapper">
		<div class="directory-header">
			<div>
				<h1 class="directory-title">Employees</h1>
				<p class="directory-subtitle"><%=count%>
					<%=count == 1 ? "member" : "members"%>
					in your organization
				</p>
			</div>
			<a href="add-employee.jsp" class="btn-add">+ Add Employee</a>
		</div>

		<div class="apple-card">
			<div class="table-responsive">
				<table class="apple-table">
					<thead>
						<tr>
							<th>ID</th>
							<th>Name</th>
							<th>Department</th>
							<th>Email</th>
							<th>Salary</th>
							<th style="text-align: right;">Actions</th>
						</tr>
					</thead>
					<tbody>
						<%
						if (list != null && !list.isEmpty()) {
							for (Employee e : list) {
						%>
						<tr>
							<td class="emp-id">#<%=e.getId()%></td>
							<td class="emp-name"><%=e.getName()%></td>
							<td><span class="dept-badge"><%=e.getDepartment()%></span></td>
							<td class="emp-email"><%=e.getEmail()%></td>
							<td class="emp-salary">$<%=String.format("%,.2f", e.getSalary())%></td>
							<td>
								<div class="action-group">
									<a href="editEmployee?id=<%=e.getId()%>"
										class="btn-apple btn-edit"> Edit </a> <a
										href="deleteEmployee?id=<%=e.getId()%>"
										class="btn-apple btn-delete"
										onclick="return confirm('Are you sure you want to delete <%=e.getName()%>?');">
										Delete </a>
								</div>
							</td>
						</tr>
						<%
						}
						} else {
						%>
						<tr>
							<td colspan="6" class="empty-state">No employees found.
								Click <strong>+ Add Employee</strong> to get started.
							</td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>
		</div>
	</div>

	<script type="module"
		src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-+PW0IDVGGwmpaBQvcXY+W0BcpHpITFB3dSfSoGvDdHtLbrLpSbpGcvtQRM/BJpz+"
		crossorigin="anonymous"></script>
</body>
</html>