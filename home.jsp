

<%-- <!DOCTYPE html>
<html lang="en">
<head>


<title>Product Home</title>
<meta name="keywords" content="">
<meta name="description" content="">
<meta name="author" content="">	
<!-- bootstrap css -->

</head>
<body>

  <div class="login_section">
     <div class="container">
    <div class="row">
      <div class="col-sm-9 col-md-7 col-lg-5 mx-auto">
        <div class="card card-signin my-5">
          <div class="card-body">
            <h5 class="card-title text-center">Product Home Page</h5>
            <p>
            <%
            String msg = (String)request.getAttribute("msg");
            String user = (String)request.getAttribute("username");
            if(msg!=null)
            	out.println(user+" "+msg);
            %>
            
            </p>
           <a href="amdproduct.jsp">Add / Update / Delete Product</a><br><br>
           <a href="GetAllProductServlet">List Of All Products</a><br><br>
           <a href="SearchServlet">Search Poduct</a><br><br>
           <a href="logout.jsp">Logout</a><br><br>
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
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Product Home</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(135deg, #74b9ff, #a29bfe);
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	font-family: 'Poppins', sans-serif;
}

.card {
	border: none;
	border-radius: 20px;
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
	transition: all 0.3s ease-in-out;
}

.card:hover {
	transform: translateY(-5px);
}

.card-title {
	font-size: 1.8rem;
	font-weight: 600;
	color: #2d3436;
}

a {
	display: inline-block;
	width: 100%;
	text-decoration: none;
	background-color: #0984e3;
	color: #fff;
	padding: 10px 0;
	border-radius: 10px;
	margin-top: 10px;
	transition: all 0.3s ease;
	text-align: center;
}

a:hover {
	background-color: #6c5ce7;
}

.msg-box {
	text-align: center;
	background-color: #dfe6e9;
	padding: 10px;
	border-radius: 10px;
	color: #2d3436;
	margin-bottom: 15px;
	font-size: 1rem;
}
</style>
</head>
<body>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-sm-10 col-md-7 col-lg-5">
				<div class="card p-4">
					<div class="card-body text-center">
						<h5 class="card-title mb-4">Student Home Page</h5>

						<p class="msg-box">
							<%
              String msg = (String)request.getAttribute("msg");
              String user = (String)request.getAttribute("username");
              if(msg!=null)
                out.println(user+" "+msg);
              %>
						</p>

						<a href="amdproduct.jsp">Add / Update / Delete Student</a> <a
							href="GetAllProductServlet">List Of All Student</a> <a
							href="SearchServlet">Search Student</a> <a href="logout.jsp">Logout</a>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
