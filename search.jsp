

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="com.univ.pojo.Product"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Search Product | Product Finder</title>

<!-- Bootstrap 5 CSS -->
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
	padding: 30px;
}

.card-title {
	font-weight: 600;
	color: #2C3E50;
	margin-bottom: 25px;
}

select.form-select {
	border-radius: 10px;
	padding: 12px;
	font-size: 15px;
	border: 2px solid #5A91FF;
	transition: all 0.3s ease;
}

select.form-select:focus {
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
						<h3 class="card-title mb-4">🔍 Search Student Details</h3>

						<form action="GetProductServlet" method="post">
							<div class="mb-4 text-start">
								<label for="productSelect" class="form-label fw-semibold">Select
									Student Enroll</label> <select class="form-select" id="productSelect"
									name="s1" required>
									<%
                    List<Product> lst = (List<Product>) request.getAttribute("allproduct");
                    if (lst != null && !lst.isEmpty()) {
                      for (Product p : lst) {
                  %>
									<option value="<%=p.getpId()%>"><%=p.getpId()%></option>
									<%	
                      }
                    } else {
                  %>
									<option disabled>No Student Found</option>
									<%
                    }
                  %>
								</select>
							</div>

							<input type="submit" value="Search Product"
								class="btn btn-custom w-100 mb-3">

							<div class="text-center mt-3">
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
<%@page import="com.univ.pojo.Product"%>
<%@page import="java.util.List"%>
<html lang="en">
<head>

<title>SearchProduct</title>


</head>
<body>

  <div class="login_section">
     <div class="container">
    <div class="row">
      <div class="col-sm-9 col-md-7 col-lg-5 mx-auto">
        <div class="card card-signin my-5">
          <div class="card-body">
          <form action="GetProductServlet" method="post">
            <h5 class="card-title text-center">Select Product Id To Search Product Details</h5>
            <select name="s1">
            
            <%
            List<Product>lst = (List<Product>)request.getAttribute("allproduct");
            if(lst!=null)
            {
            	for(int i=0; i<lst.size(); i++)
            	{
            		Product p = lst.get(i);
            		%>
            		<option value="<%=p.getpId()%>"><%=p.getpId()%></option>
            		<%
            	}
            }
            %>
            
            
           </select>
           <br>
           <br>
           <input type="submit" value="Search Product">
           <br>
           <br>
           <a href="index.jsp">Back To Product Home</a><br><br>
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