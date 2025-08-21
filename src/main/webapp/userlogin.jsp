<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    if (session != null && session.getAttribute("user_id") != null) {
        response.sendRedirect("mainpage.jsp");
        return;
    }

    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <link rel="stylesheet" href="userlogin.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
  <title>User Login Page</title>
</head>

<body>
  <div class="container" id="container">
    <!-- Sign In Form -->
    <div class="form-container sign-in">
      <form action="UserLoginServlet" method="post">
        <h1>User Sign In</h1>
        <div class="social-icons">
          <a href="#" class="icon"><i class="fa-brands fa-google-plus-g"></i></a>
          <a href="#" class="icon"><i class="fa-brands fa-facebook-f"></i></a>
          <a href="#" class="icon"><i class="fa-brands fa-github"></i></a>
          <a href="#" class="icon"><i class="fa-brands fa-linkedin-in"></i></a>
        </div>
        <span>or use your email and password</span>
        <input type="email" name="user_email" placeholder="Email" required />
        <input type="password" name="user_password" placeholder="Password" required />
        <button type="submit">Sign In</button>
        <a href='adminlogin.jsp'>This is For ADMIN Login!!!</a>

        <% if (error != null) { %>
          <p style="color:red; margin-top:10px;"><%= error %></p>
        <% } %>
        <% if (success != null) { %>
          <p style="color:green; margin-top:10px;"><%= success %></p>
        <% } %>
      </form>
    </div>

    <!-- Sign Up Form -->
    <div class="form-container sign-up">
      <form action="UserSignupServlet" method="post">
        <h1>Create Account</h1>
        <input type="text" name="user_name" placeholder="Name" required>
        <input type="radio" name="user_gender" value="male">Male &nbsp;
        <input type="radio" name="user_gender" value="female">Female &nbsp;
        <input type="email" name="user_email" placeholder="Email" required>
        <input type="password" name="user_password" placeholder="Password" required>
        <input type="date" name="user_dob" required>
        <select name="user_city">
          <option value="yangon">Yangon</option>
          <option value="taunggyi">Taunggyi</option>
          <option value="mandalay">Mandalay</option>
          <option value="kalaw">Kalaw</option>
        </select>
        <button type="submit">Sign Up</button>
      </form>
    </div>

    <!-- Toggle Panels -->
    <div class="toggle-container">
      <div class="toggle">
        <div class="toggle-panel toggle-left">
          <h1>Welcome Back!</h1>
          <p>Enter your personal details to use all of the site's features</p>
          <button class="hidden" id="login">Sign In</button>
        </div>
        <div class="toggle-panel toggle-right">
          <h1>Hello, Friend!</h1>
          <p>Register with your personal details to use all of the site’s features</p>
          <button class="hidden" id="register">Sign Up</button>
        </div>
      </div>
    </div>
  </div>

  <script src="signin-signup.js"></script>
</body>
</html>