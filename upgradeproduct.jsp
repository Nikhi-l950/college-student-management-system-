

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="com.univ.pojo.Product"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Upgrade Product | Product Management</title>

<!-- Bootstrap 5 -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Google Fonts -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap"
	rel="stylesheet">

<!-- Custom CSS -->
<style>
body {
	background: linear-gradient(135deg, #6A5ACD, #5A91FF);
	font-family: 'Poppins', sans-serif;
	color: #333;
	min-height: 100vh;
}

.card {
	border: none;
	border-radius: 18px;
	box-shadow: 0 6px 25px rgba(0, 0, 0, 0.2);
	padding: 35px;
	animation: fadeIn 1s ease;
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(30px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
.card-title {
	font-weight: 600;
	color: #2C3E50;
	margin-bottom: 25px;
}

.form-control {
	border-radius: 10px;
	padding: 12px;
	font-size: 15px;
	border: 2px solid #5A91FF;
	transition: all 0.3s ease;
}

.form-control:focus {
	border-color: #3B4DC2;
	box-shadow: 0 0 8px rgba(90, 145, 255, 0.6);
}

.btn-custom {
	background-color: #5563DE;
	color: white;
	border-radius: 10px;
	font-weight: 500;
	transition: all 0.3s ease;
	padding: 10px 20px;
	border: none;
}

.btn-custom:hover {
	background-color: #3B4DC2;
	transform: scale(1.05);
}

a {
	text-decoration: none;
	color: #5563DE;
	font-weight: 500;
}

a:hover {
	text-decoration: underline;
}

.container {
	margin-top: 90px;
}
</style>
</head>

<body>
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-6 col-lg-5">
				<div class="card">
					<div class="card-body text-center">
						<h3 class="card-title">🔧 Upgrade Student Details</h3>

						<%
            String msg = (String)request.getAttribute("msg");
            if(msg!=null) {
            %>
						<div class="alert alert-info"><%=msg %></div>
						<%
            }
            Product p = (Product)request.getAttribute("product");
            if(p!=null) {
            %>

						<form action="AMDProductServlet" method="post"
							class="text-start mt-4">

							<div class="mb-3">
								<label class="form-label fw-semibold">Student Enroll</label> <input
									type="text" class="form-control" name="pid"
									value="<%=p.getpId()%>" readonly>
							</div>

							<div class="mb-3">
								<label class="form-label fw-semibold">Student Name</label> <input
									type="text" class="form-control" name="pname"
									value="<%=p.getpName()%>" required>
							</div>

							<div class="mb-3">
								<label class="form-label fw-semibold">Student CGPA</label> <input
									type="text" class="form-control" name="price"
									value="<%=p.getPrice()%>" required>
							</div>

							<button type="submit" name="b1" value="Upgrade Product"
								class="btn btn-custom w-100">🚀 Upgrade Student</button>

						</form>
						<%
            } else {
            %>
						<div class="alert alert-warning mt-3">No Student details
							found. Please go back and select a Student to upgrade.</div>
						<%
            }
            %>

						<div class="text-center mt-4">
							<a href="index.jsp">← Back To Student Home</a>
						</div>

					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
