

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import=" com.univ.pojo.Product"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>All Products | Product List</title>

<!-- Bootstrap CSS -->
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
	background: linear-gradient(135deg, #5A91FF, #6A5ACD);
	font-family: 'Poppins', sans-serif;
	color: #333;
	min-height: 100vh;
}

.card {
	border: none;
	border-radius: 18px;
	box-shadow: 0 6px 25px rgba(0, 0, 0, 0.2);
	overflow: hidden;
}

.card-title {
	font-weight: 600;
	color: #2C3E50;
	margin-bottom: 25px;
}

.table {
	background-color: white;
	border-radius: 12px;
	overflow: hidden;
}

.table thead {
	background-color: #5563DE;
	color: white;
}

.table tbody tr:hover {
	background-color: #f1f3ff;
	transition: 0.3s ease;
}

.btn-custom {
	background-color: #5563DE;
	color: white;
	border-radius: 10px;
	font-weight: 500;
	transition: all 0.3s ease;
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
	margin-top: 80px;
}
</style>
</head>

<body>
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-8">
				<div class="card p-4">
					<div class="card-body">
						<h3 class="card-title text-center">📋 List of All Student</h3>

						<div class="table-responsive">
							<table class="table table-bordered text-center align-middle">
								<thead>
									<tr>
										<th>S.No.</th>
										<th>Student Enroll</th>
										<th>Student Name</th>
										<th>Student CGPA</th>
									</tr>
								</thead>
								<tbody>
									<%
                    List<Product> lst = (List<Product>) request.getAttribute("allproduct");
                    if (lst != null && !lst.isEmpty()) {
                      for (int i = 0; i < lst.size(); i++) {
                        Product p = lst.get(i);
                  %>
									<tr>
										<td><%= i + 1 %></td>
										<td><%= p.getpId() %></td>
										<td><%= p.getpName() %></td>
										<td><%= p.getPrice() %></td>
									</tr>
									<%
                      }
                    } else {
                  %>
									<tr>
										<td colspan="4" style="color: red;">No Student Found!</td>
									</tr>
									<%
                    }
                  %>
								</tbody>
							</table>
						</div>

						<div class="text-center mt-4">
							<a href="index.jsp" class="btn btn-custom px-4">← Back to
								Student Home</a>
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

<%-- <!DOCTYPE html>
<%@page import="com.univ.pojo.Product"%>
<%@page import="java.util.List"%>
<html lang="en">
<head>

<title>ListProduct</title>

</head>
<body>

  <div class="login_section">
     <div class="container">
    <div class="row">
      <div class="col-sm-9 col-md-7 col-lg-5 mx-auto">
        <div class="card card-signin my-5">
          <div class="card-body">
            <h5 class="card-title text-center">List Of All Products</h5>
            <table class="table table-bordered">
            <tr>
            	<th>S.No.</th>
            	<th>Product Id</th>
            	<th>Product Name</th>
            	<th>Product Price</th>
            </tr>
            <%
            List<Product>lst = (List<Product>)request.getAttribute("allproduct");
            if(lst!=null)
            {
            	for(int i=0; i<lst.size(); i++)
            	{
            		Product p = lst.get(i);
            		%>
            		<tr>
            			<td><%=i %></td>
            			<td><%=p.getpId() %></td>
            			<td><%=p.getpName() %></td>
            			<td><%=p.getPrice() %></td>
            		</tr>
            		<%
            	}
            }
            %>
            
            
           </table>
           <br>
           <br>
           <a href="index.jsp">Back To Product Home</a><br><br>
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