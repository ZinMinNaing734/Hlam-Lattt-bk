<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
   
    if (session != null && session.getAttribute("admin_id") != null) {
        response.sendRedirect("mainpage.html");
        return;
    }

    String error = request.getParameter("error");
    String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Login</title>
  <link rel="stylesheet" href="adminlogin.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css"/>
</head>

<body>
  <div class="container">
    <div class="form-container sign-in">
      <form action="AdminLoginServlet" method="post">
        <h1>Admin Sign-In</h1>
        <div class="social-icons">
          <a href="#" class="icon"><i class="fa-brands fa-google-plus-g"></i></a>
          <a href="#" class="icon"><i class="fa-brands fa-facebook-f"></i></a>
          <a href="#" class="icon"><i class="fa-brands fa-github"></i></a>
          <a href="#" class="icon"><i class="fa-brands fa-linkedin-in"></i></a>
        </div>
        <span>Use your admin credentials</span>
        <input type="email" name="admin_email" placeholder="Admin Email" required />
        <input type="password" name="admin_password" placeholder="Password" required />
        <button type="submit">Sign In</button>

        <% if (error != null) { %>
          <p style="color:red; margin-top:10px;"><%= error %></p>
        <% } else if (success != null) { %>
          <p style="color:green; margin-top:10px;"><%= success %></p>
        <% } %>
      </form>
    </div>
  </div>
</body>
</html>