<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<style>
.apple-navbar {
	position: sticky;
	top: 0;
	z-index: 1030;
	width: 100%;
	background-color: rgba(255, 255, 255, 0.78);
	backdrop-filter: saturate(180%) blur(20px);
	-webkit-backdrop-filter: saturate(180%) blur(20px);
	border-bottom: 1px solid rgba(0, 0, 0, 0.08);
	padding: 10px 0;
	font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text",
		"SF Pro Display", "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
}

.apple-navbar .navbar-inner {
	width: 100%;
	padding: 0 32px;
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.apple-navbar .navbar-brand {
	font-size: 1.05rem;
	font-weight: 600;
	letter-spacing: -0.02em;
	color: #1d1d1f;
	text-decoration: none;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	flex-shrink: 0;
	transition: opacity 0.2s ease;
}

.apple-navbar .navbar-brand:hover {
	opacity: 0.7;
	color: #1d1d1f;
}

.apple-navbar .nav-link {
	font-size: 0.875rem;
	font-weight: 400;
	color: rgba(29, 29, 31, 0.8);
	padding: 6px 14px;
	border-radius: 999px;
	transition: color 0.2s ease, background-color 0.2s ease;
	text-decoration: none;
	white-space: nowrap;
}

.apple-navbar .nav-link:hover, .apple-navbar .nav-link:focus {
	color: #1d1d1f;
	background-color: rgba(0, 0, 0, 0.045);
}

.apple-search-form {
	position: relative;
	display: flex;
	align-items: center;
	margin: 0;
	flex-shrink: 0;
}

.apple-search-input {
	height: 34px;
	width: 210px;
	padding: 0 14px 0 34px;
	font-size: 0.85rem;
	color: #1d1d1f;
	background-color: rgba(118, 118, 128, 0.12);
	border: 1px solid transparent;
	border-radius: 999px;
	outline: none;
	transition: all 0.2s ease;
}

.apple-search-input::placeholder {
	color: #86868b;
}

.apple-search-input:focus {
	background-color: #ffffff;
	border-color: rgba(0, 113, 227, 0.5);
	box-shadow: 0 0 0 3px rgba(0, 113, 227, 0.15);
	width: 240px;
}

.apple-search-btn {
	position: absolute;
	left: 11px;
	background: none;
	border: none;
	padding: 0;
	color: #86868b;
	display: flex;
	align-items: center;
	justify-content: center;
	cursor: pointer;
}

.apple-search-btn:hover {
	color: #1d1d1f;
}

.apple-toggler {
	border: none;
	background: transparent;
	padding: 6px;
	border-radius: 8px;
	color: #1d1d1f;
}

.apple-toggler:hover {
	background-color: rgba(0, 0, 0, 0.05);
}

/* Desktop: spread Logo (left), Nav Links (center), Search (right) */
@media ( min-width : 768px) {
	dialog.apple-drawer {
		flex: 1;
		display: flex;
		align-items: center;
		background: transparent;
		border: none;
		padding: 0;
		margin: 0;
		width: auto;
		max-width: none;
	}
	.apple-drawer-body {
		display: flex;
		align-items: center;
		justify-content: space-between;
		width: 100%;
		padding: 0;
	}
	.apple-navbar .navbar-nav {
		display: flex;
		flex-direction: row;
		align-items: center;
		gap: 8px;
		margin: 0 auto;
	}
}

/* Mobile Drawer Styling */
dialog.apple-drawer {
	background-color: rgba(255, 255, 255, 0.92);
	backdrop-filter: saturate(180%) blur(24px);
	-webkit-backdrop-filter: saturate(180%) blur(24px);
	border-left: 1px solid rgba(0, 0, 0, 0.08);
}

@media ( max-width : 767.98px) {
	.apple-navbar .navbar-inner {
		padding: 0 20px;
	}
	.apple-navbar .navbar-nav {
		gap: 4px;
		margin-bottom: 16px;
	}
	.apple-search-input, .apple-search-input:focus {
		width: 100%;
	}
}
</style>

<nav class="navbar md:navbar-expand apple-navbar">
	<div class="navbar-inner">
		<a class="navbar-brand" href="index.jsp"> <!-- Minimal Apple-style geometric mark -->
			<svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor"
				aria-hidden="true">
				<path
					d="M12 2L3 7v10l9 5 9-5V7l-9-5zm0 2.18L18.6 7.8 12 11.42 5.4 7.8 12 4.18zM5 9.48l6 3.3v6.56l-6-3.33V9.48zm8 9.86v-6.56l6-3.3v6.53l-6 3.33z" />
			</svg> <span>EmployeeOS</span>
		</a>

		<button class="btn-icon navbar-toggler apple-toggler" type="button"
			data-bs-toggle="drawer" data-bs-target="#navbarDrawer"
			aria-controls="navbarDrawer" aria-label="Toggle navigation">
			<span class="navbar-toggler-icon" aria-hidden="true"></span>
		</button>

		<dialog class="drawer drawer-end apple-drawer" id="navbarDrawer"
			aria-labelledby="navbarDrawerLabel">
		<div class="drawer-header border-bottom"
			style="border-color: rgba(0, 0, 0, 0.06) !important;">
			<h5 class="drawer-title" id="navbarDrawerLabel"
				style="font-weight: 600; color: #1d1d1f;">Menu</h5>
			<button type="button" class="btn-close" data-bs-dismiss="drawer"
				aria-label="Close"></button>
		</div>
		<div class="drawer-body apple-drawer-body mb-2 md:mb-0">
			<ul class="nav navbar-nav">
				<li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
				<li class="nav-item"><a class="nav-link"
					href="employee-register.jsp">Employee</a></li>
				<li class="nav-item"><a class="nav-link" href="employee">Read</a></li>
			</ul>

			<form class="apple-search-form" role="search" action="employee"
				method="get">
				<button class="apple-search-btn" type="submit" aria-label="Search">
					<svg width="14" height="14" viewBox="0 0 24 24" fill="none"
						stroke="currentColor" stroke-width="2.2" stroke-linecap="round"
						stroke-linejoin="round">
							<circle cx="11" cy="11" r="8"></circle>
							<line x1="21" y1="21" x2="16.65" y2="16.65"></line>
						</svg>
				</button>
				<input class="apple-search-input" type="search" name="q"
					placeholder="Search employees" aria-label="Search" />
			</form>
		</div>
		</dialog>
	</div>
</nav>