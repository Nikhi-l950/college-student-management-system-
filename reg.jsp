

<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>Login — Dream University</title>
<style>
:root {
	--bg: #f4f7fb;
	--card: #ffffff;
	--accent: #2b6ef6;
	--muted: #6b7280;
	--danger: #e53e3e;
	font-family: Inter, system-ui, -apple-system, "Segoe UI", Roboto,
		"Helvetica Neue", Arial;
}

* {
	box-sizing: border-box
}

html, body {
	height: 100%
}

body {
	margin: 0;
	background: linear-gradient(180deg, var(--bg), #eef3fb);
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 32px;
	color: #111827;
}

.container {
	width: 100%;
	max-width: 420px;
	background: var(--card);
	border-radius: 12px;
	box-shadow: 0 6px 24px rgba(16, 24, 40, .08);
	padding: 28px;
}

.brand {
	text-align: center;
	margin-bottom: 18px;
}

.brand h1 {
	margin: 0;
	font-size: 20px;
	letter-spacing: 0.2px;
}

p.lead {
	margin: 8px 0 20px;
	color: var(--muted);
	font-size: 14px;
	text-align: center;
}

form {
	display: grid;
	gap: 12px;
}

label {
	font-size: 13px;
	color: #111827;
	display: block;
	margin-bottom: 6px;
}

.field {
	position: relative;
	display: flex;
	flex-direction: column;
}

input[type="email"], input[type="password"] {
	width: 100%;
	padding: 12px 12px;
	border: 1px solid #e6e9ef;
	border-radius: 8px;
	font-size: 14px;
	background: #fff;
	outline: none;
	transition: box-shadow .12s, border-color .12s;
}

input:focus {
	box-shadow: 0 0 0 4px rgba(43, 110, 246, 0.08);
	border-color: var(--accent);
}

.password-row {
	display: flex;
	gap: 8px;
	align-items: center;
}

.toggle-pw {
	background: transparent;
	border: none;
	color: var(--muted);
	font-size: 13px;
	cursor: pointer;
	padding: 8px;
}

.options {
	display: flex;
	align-items: center;
	justify-content: space-between;
	font-size: 13px;
	color: var(--muted);
}

.checkbox {
	display: flex;
	align-items: center;
	gap: 8px;
}

button[type="submit"] {
	width: 100%;
	padding: 12px;
	border-radius: 8px;
	border: 0;
	background: linear-gradient(90deg, var(--accent), #1f4fe1);
	color: #fff;
	font-weight: 600;
	font-size: 15px;
	cursor: pointer;
}

button[type="submit"]:disabled {
	opacity: .6;
	cursor: not-allowed;
}

.meta {
	margin-top: 12px;
	text-align: center;
	font-size: 13px;
	color: var(--muted);
}

a.inline {
	color: var(--accent);
	text-decoration: none;
}

.error {
	color: var(--danger);
	font-size: 13px;
}

@media ( max-width :420px) {
	.container {
		padding: 20px
	}
}
</style>
</head>
<body>
	<main class="container" aria-labelledby="login-heading">
		<div class="brand">
			<h1 id="login-heading">Welcome back</h1>
			<p class="lead">Sign in to continue to Dream University</p>
			<p>
				<%
            String msg = (String)request.getAttribute("msg");
            if(msg!=null)
            	out.println(msg);
            %>

			</p>
		</div>

		<form id="loginForm" novalidate>
			<div class="field">
				<label for="email">Email</label> <input id="email" name="email"
					type="email" inputmode="email" placeholder="you@example.com"
					required autocomplete="email" />
				<div id="emailError" class="error" aria-live="polite"
					style="display: none"></div>
			</div>

			<div class="field">
				<div
					style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 6px">
					<label for="password">Password</label>

				</div>

				<div class="password-row">
					<input id="password" name="password" type="password"
						placeholder="enter password" required
						autocomplete="current-password" />
					<button type="button" class="toggle-pw" id="togglePw"
						aria-pressed="false" aria-label="Show password">Show</button>
				</div>
				<div id="pwError" class="error" aria-live="polite"
					style="display: none"></div>
			</div>

			<div class="options">
				<label class="checkbox"> <input type="checkbox"
					id="remember" name="remember" /> <span
					style="font-size: 13px; color: var(--muted)">Remember me</span>
				</label> <span style="font-size: 13px; color: var(--muted)">Need an
					account? <a href="registration.html" class="inline">Sign up</a>
				</span>
			</div>

			<div>
				<button type="submit" id="submitBtn">Sign in</button>
			</div>

			<div id="formMessage" class="meta" aria-live="polite"
				style="display: none"></div>

		</form>
	</main>


</body>
</html>
