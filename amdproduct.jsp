

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Products | AMD Product</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap"
	rel="stylesheet">

<!-- Custom CSS -->
<style>
body {
	background: linear-gradient(135deg, #74ABE2, #5563DE);
	font-family: 'Poppins', sans-serif;
	color: #333;
	min-height: 100vh;
}

.card {
	border: none;
	border-radius: 20px;
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.2);
}

.card-title {
	font-weight: 600;
	color: #2C3E50;
}

.form-control {
	border-radius: 12px;
	padding: 12px;
}

.form-control:focus {
	box-shadow: 0 0 8px rgba(85, 99, 222, 0.6);
	border-color: #5563DE;
}

.btn-custom {
	border-radius: 12px;
	font-weight: 600;
	transition: all 0.3s ease;
}

.btn-custom:hover {
	transform: scale(1.05);
}

a {
	text-decoration: none;
	color: #5563DE;
}

a:hover {
	text-decoration: underline;
}

.msg-box {
	text-align: center;
	font-weight: 500;
	color: green;
	margin-bottom: 15px;
}

.container {
	margin-top: 80px;
}
</style>
</head>

<body>
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-6 col-lg-5">
				<div class="card p-4">
					<div class="card-body">
						<h3 class="card-title text-center mb-4">Add / Update / Delete
							Student</h3>

						<p class="msg-box">
							<%
                String msg = (String) request.getAttribute("msg");
                if (msg != null)
                  out.println(msg);
              %>
						</p>

						<form action="AMDProductServlet" method="post">
							<div class="mb-3">
								<label class="form-label">Student Enroll</label> <input
									type="text" name="pid" class="form-control"
									placeholder="Enter Student Enroll" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Student Name</label> <input
									type="text" name="pname" class="form-control"
									placeholder="Enter Student Name" required>
							</div>

							<div class="mb-4">
								<label class="form-label">Student CGPA</label> <input
									type="text" name="price" class="form-control"
									placeholder="Enter Student CGPA" required>
							</div>

							<div class="d-grid gap-2">
								<button class="btn btn-success btn-custom" type="submit"
									name="b1" value="Add Product">Add Student</button>
								<button class="btn btn-warning btn-custom" type="submit"
									name="b1" value="Update Product">Update Student</button>
								<button class="btn btn-danger btn-custom" type="submit"
									name="b1" value="Delete Product">Delete Student</button>
							</div>

							<hr class="my-4">
							<div class="text-center">
								<a href="index.jsp">← Back to Student Home</a>
							</div>
						</form>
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

<%-- <!DOCTYPE html>
<html lang="en">
<head>

<title>AMD Product</title>

</head>
<body>

  <div class="login_section">
     <div class="container">
    <div class="row">
      <div class="col-sm-9 col-md-7 col-lg-5 mx-auto">
        <div class="card card-signin my-5">
          <div class="card-body">
            <h5 class="card-title text-center">Add/Update/Depete Products</h5>
                          <p>
            <%
            String msg = (String)request.getAttribute("msg");
            if(msg!=null)
            	out.println(msg);
            %>
            
            </p>
            
            <form class="form-signin" action="AMDProductServlet" method="post">
              
            <br>
            <br>
              <div class="form-label-group">
                <input type="text" id="inputEmail" class="form-control" name="pid" placeholder="Product Id" required autofocus>
                <label for="inputEmail">Product Id</label>
              </div>

              <div class="form-label-group">
                <input type="text" id="inputEmail" class="form-control" name="pname" placeholder="Product Id" required autofocus>
                <label for="inputEmail">Product Name</label>
              </div>
              
              <div class="form-label-group">
                <input type="text" id="inputEmail" class="form-control" name="price" placeholder="Product Id" required autofocus>
                <label for="inputEmail">Product Price</label>
              </div>
              <input class="btn btn-lg btn-primary btn-block text-uppercase" type="submit" name="b1" value="Add Product">
              <input class="btn btn-lg btn-primary btn-block text-uppercase" type="submit" name="b1" value="Update Product">
              <input class="btn btn-lg btn-primary btn-block text-uppercase" type="submit" name="b1" value="Delete Product">
              <hr class="my-4">
              <a href="index.jsp">Back To Product Home</a>
            </form>
          </div>
        </div>
      </div>
    </div>
  </div>
    </div>
  </div>
  <!-- login section end-->


</body>
</html> --%>