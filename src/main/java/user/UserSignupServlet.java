package user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UserSignupServlet")
public class UserSignupServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("user_name");
        String gender = request.getParameter("user_gender");
        String email = request.getParameter("user_email");
        String password = request.getParameter("user_password");
        String dob = request.getParameter("user_dob");
        String city = request.getParameter("user_city");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/donation", "root", "root");
                PreparedStatement checkStmt = conn.prepareStatement("SELECT * FROM user WHERE user_email = ?");
                PreparedStatement insertStmt = conn.prepareStatement(
                    "INSERT INTO user (user_name, user_gender, user_email, user_password, user_dob, user_city) VALUES (?, ?, ?, ?, ?, ?)");
            ) {
                checkStmt.setString(1, email);
                ResultSet rs = checkStmt.executeQuery();
                if (rs.next()) {
                    request.setAttribute("error", "Email already registered.");
                    request.getRequestDispatcher("userlogin.jsp").forward(request, response);
                    return;
                }

                insertStmt.setString(1, name);
                insertStmt.setString(2, gender);
                insertStmt.setString(3, email);
                insertStmt.setString(4, password);
                insertStmt.setString(5, dob);
                insertStmt.setString(6, city);

                int rows = insertStmt.executeUpdate();
                if (rows > 0) {
                    request.setAttribute("message", "Registration successful! Please log in.");
                    request.getRequestDispatcher("signupsuccess.html").forward(request, response);
                } else {
                    request.setAttribute("error", "Registration failed.");
                    request.getRequestDispatcher("userlogin.jsp").forward(request, response);
                }
            }

        } catch (Exception e) {
            request.setAttribute("error", "Server error: " + e.getMessage());
            request.getRequestDispatcher("userlogin.jsp").forward(request, response);
        }
    }
}