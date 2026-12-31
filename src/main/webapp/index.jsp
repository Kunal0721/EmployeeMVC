<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>EmployeeOS — Home</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-MKn5NWVBEuQXJE7TSKSgPUmMiSCmVTfCsR+VSSeQpHnoyJQZZFn/kBn+Ht5jZDPQ"
	crossorigin="anonymous">
<style>
:root {
	--apple-bg: #ffffff;
	--apple-surface: #f5f5f7;
	--apple-text: #1d1d1f;
	--apple-secondary: #6e6e73;
	--apple-border: rgba(0, 0, 0, 0.08);
	--apple-blue: #0071e3;
	--apple-blue-hover: #0077ed;
}

body {
	background-color: var(--apple-bg);
	color: var(--apple-text);
	font-family: -apple-system, BlinkMacSystemFont, "SF Pro Display",
		"SF Pro Text", "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
	-webkit-font-smoothing: antialiased;
	margin: 0;
}

.hero-section {
	max-width: 980px;
	margin: 0 auto;
	padding: 112px 24px 80px;
	text-align: center;
}

.hero-eyebrow {
	display: inline-block;
	font-size: 0.8rem;
	font-weight: 600;
	letter-spacing: 0.04em;
	text-transform: uppercase;
	color: var(--apple-blue);
	background-color: rgba(0, 113, 227, 0.08);
	padding: 6px 14px;
	border-radius: 999px;
	margin-bottom: 24px;
}

.hero-title {
	font-size: clamp(2.5rem, 6vw, 4.25rem);
	font-weight: 600;
	letter-spacing: -0.035em;
	line-height: 1.06;
	color: var(--apple-text);
	margin: 0 auto 20px;
	max-width: 780px;
}

.hero-subtitle {
	font-size: clamp(1.05rem, 2vw, 1.3rem);
	font-weight: 400;
	line-height: 1.5;
	color: var(--apple-secondary);
	max-width: 580px;
	margin: 0 auto 40px;
	letter-spacing: -0.01em;
}

.hero-actions {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 14px;
	flex-wrap: wrap;
}

.btn-apple-primary {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	padding: 12px 28px;
	border-radius: 999px;
	background-color: var(--apple-blue);
	color: #ffffff;
	font-size: 0.95rem;
	font-weight: 500;
	text-decoration: none;
	transition: background-color 0.2s ease, transform 0.1s ease;
}

.btn-apple-primary:hover {
	background-color: var(--apple-blue-hover);
	color: #ffffff;
}

.btn-apple-primary:active {
	transform: scale(0.98);
}

.btn-apple-secondary {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	padding: 12px 28px;
	border-radius: 999px;
	background-color: #f5f5f7;
	color: var(--apple-text);
	font-size: 0.95rem;
	font-weight: 500;
	text-decoration: none;
	transition: background-color 0.2s ease, transform 0.1s ease;
}

.btn-apple-secondary:hover {
	background-color: #e8e8ed;
	color: var(--apple-text);
}

.features-section {
	max-width: 1120px;
	margin: 0 auto;
	padding: 0 24px 96px;
}

.feature-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 20px;
}

.feature-card {
	background-color: var(--apple-surface);
	border: 1px solid rgba(0, 0, 0, 0.04);
	border-radius: 24px;
	padding: 36px 32px;
	text-decoration: none;
	color: inherit;
	transition: transform 0.25s ease, box-shadow 0.25s ease,
		background-color 0.25s ease;
	display: flex;
	flex-direction: column;
	gap: 14px;
}

.feature-card:hover {
	transform: translateY(-3px);
	background-color: #ffffff;
	box-shadow: 0 12px 36px rgba(0, 0, 0, 0.06);
	border-color: var(--apple-border);
}

.feature-icon {
	width: 44px;
	height: 44px;
	border-radius: 12px;
	background-color: #ffffff;
	border: 1px solid var(--apple-border);
	display: flex;
	align-items: center;
	justify-content: center;
	color: var(--apple-text);
}

.feature-title {
	font-size: 1.15rem;
	font-weight: 600;
	letter-spacing: -0.015em;
	margin: 4px 0 0;
	color: var(--apple-text);
}

.feature-desc {
	font-size: 0.92rem;
	line-height: 1.5;
	color: var(--apple-secondary);
	margin: 0;
}

.home-footer {
	border-top: 1px solid var(--apple-border);
	padding: 28px 24px;
	text-align: center;
	font-size: 0.82rem;
	color: #86868b;
}

@media ( max-width : 767.98px) {
	.hero-section {
		padding: 72px 20px 56px;
	}
	.feature-grid {
		grid-template-columns: 1fr;
	}
}
</style>
</head>
<body>
	<%@ include file="navbar.jsp"%>

	<main>
		<section class="hero-section">
			<span class="hero-eyebrow">EmployeeOS</span>
			<h1 class="hero-title">Workforce management, simplified.</h1>
			<p class="hero-subtitle">A calm, focused space to add team
				members, review records, and keep your organization organized
				without the clutter.</p>
			<div class="hero-actions">
				<a href="employee-register.jsp" class="btn-apple-primary">Add
					Employee</a> <a href="employee" class="btn-apple-secondary">View
					Directory &rarr;</a>
			</div>
		</section>

		<section class="features-section">
			<div class="feature-grid">
				<a href="employee-register.jsp" class="feature-card">
					<div class="feature-icon" aria-hidden="true">
						<svg width="20" height="20" viewBox="0 0 24 24" fill="none"
							stroke="currentColor" stroke-width="1.8" stroke-linecap="round"
							stroke-linejoin="round">
							<path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
							<circle cx="8.5" cy="7" r="4"></circle>
							<line x1="20" y1="8" x2="20" y2="14"></line>
							<line x1="23" y1="11" x2="17" y2="11"></line>
						</svg>
					</div>
					<h2 class="feature-title">Quick Onboarding</h2>
					<p class="feature-desc">Register new employees in seconds with
						a clean, distraction-free form.</p>
				</a> <a href="employee" class="feature-card">
					<div class="feature-icon" aria-hidden="true">
						<svg width="20" height="20" viewBox="0 0 24 24" fill="none"
							stroke="currentColor" stroke-width="1.8" stroke-linecap="round"
							stroke-linejoin="round">
							<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
							<line x1="3" y1="9" x2="21" y2="9"></line>
							<line x1="9" y1="21" x2="9" y2="9"></line>
						</svg>
					</div>
					<h2 class="feature-title">Clear Directory</h2>
					<p class="feature-desc">Browse IDs, roles, departments, emails,
						and salaries in one structured table.</p>
				</a> <a href="employee" class="feature-card">
					<div class="feature-icon" aria-hidden="true">
						<svg width="20" height="20" viewBox="0 0 24 24" fill="none"
							stroke="currentColor" stroke-width="1.8" stroke-linecap="round"
							stroke-linejoin="round">
							<path d="M12 20h9"></path>
							<path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path>
						</svg>
					</div>
					<h2 class="feature-title">Instant Updates</h2>
					<p class="feature-desc">Edit details or remove outdated records
						right from the directory with confirmation.</p>
				</a>
			</div>
		</section>
	</main>

	<footer class="home-footer"> EmployeeOS &middot; Simple
		Employee Management System </footer>

	<script type="module"
		src="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-+PW0IDVGGwmpaBQvcXY+W0BcpHpITFB3dSfSoGvDdHtLbrLpSbpGcvtQRM/BJpz+"
		crossorigin="anonymous"></script>
</body>
</html>