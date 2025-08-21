package user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UserLoginServlet")
public class UserLoginServlet extends HttpServlet {
    private static final String query =
        "SELECT user_id, user_name FROM user WHERE user_email = ? AND user_password = ?";

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String email = req.getParameter("user_email");
        String password = req.getParameter("user_password");

        if (email == null || password == null || email.trim().isEmpty() || password.trim().isEmpty()) {
            req.setAttribute("error", "Email and Password must not be empty");
            req.getRequestDispatcher("userlogin.jsp").forward(req, res);
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/donation", "root", "root");
                PreparedStatement ps = con.prepareStatement(query);
            ) {
                ps.setString(1, email.trim());
                ps.setString(2, password.trim());

                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    int userId = rs.getInt("user_id");
                    String userName = rs.getString("user_name");

                    HttpSession session = req.getSession(true);
                    session.setAttribute("user_id", userId);
                    session.setAttribute("username", userName);

                    res.sendRedirect("mainpage.jsp");
                } else {
                    req.setAttribute("error", "Invalid email or password");
                    req.getRequestDispatcher("userlogin.jsp").forward(req, res);
                }
            }
        } catch (Exception e) {
            req.setAttribute("error", "Server error: " + e.getMessage());
            req.getRequestDispatcher("userlogin.jsp").forward(req, res);
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        doPost(req, res);
    }
}