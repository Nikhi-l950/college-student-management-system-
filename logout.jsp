<%-- 

<!DOCTYPE html>
<html lang="en">
<head>

</head>
<body>

	<div class="login_section">
		<div class="container">
			<div class="row">
				<div class="col-sm-9 col-md-7 col-lg-5 mx-auto">
					<div class="card card-signin my-5">
						<div class="card-body">
							<h5 class="card-title text-center">Product Home Page</h5>

							<h3>
								Bye ,
								<%
            String user = (String)session.getAttribute("username");
            
            if(user!=null)
            	out.println(user);
            session.invalidate();
            %>
								Thanks For Visiting .....Fir Annnaaaaannn!
							</h3>

							<a href="login.jsp">Click Here For Login Again.....!</a><br>
							<br>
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
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Home Page</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
        height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: "Poppins", sans-serif;
    }

    .card {
        border: none;
        border-radius: 20px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        background-color: #fff;
        transition: all 0.3s ease;
    }

    .card:hover {
        transform: translateY(-5px);
    }

    .card-title {
        font-size: 1.8rem;
        font-weight: 600;
        color: #2575fc;
    }

    h3 {
        color: #333;
        font-weight: 500;
    }

    a {
        text-decoration: none;
        color: #fff;
        background-color: #2575fc;
        padding: 10px 20px;
        border-radius: 10px;
        transition: all 0.3s ease;
    }

    a:hover {
        background-color: #1a5de6;
    }
</style>
</head>

<body>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="card text-center p-5">
                <h5 class="card-title mb-4">Student Home Page</h5>

                <h3>
                    Bye,
                    <%
                        String user = (String)session.getAttribute("username");
                        if(user != null) {
                            out.println(user);
                        }
                        session.invalidate();
                    %>
                    👋 <br><br>
                    Thanks for visiting! <br> See you again soon 😊
                </h3>

                <br>
                <a href="login.jsp">Click Here to Login Again</a>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
