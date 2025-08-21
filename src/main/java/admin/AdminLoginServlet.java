package admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    private static final String query =
        "SELECT admin_name FROM admin WHERE admin_email = ? AND admin_password = ?";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        res.setContentType("text/html;charset=UTF-8");

        String admin_email = req.getParameter("admin_email");
        String admin_password = req.getParameter("admin_password");

        // ✅ Fixed condition with proper logical operators
        if (admin_email == null || admin_password == null ||
            admin_email.trim().isEmpty() || admin_password.trim().isEmpty()) {
            res.sendRedirect("adminlogin.jsp?error=Email and Password must not be empty.");
            return;
        }

        admin_email = admin_email.trim();
        admin_password = admin_password.trim();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            res.sendRedirect("adminlogin.jsp?error=JDBC Driver not found.");
            return;
        }

        try (
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/donation", "root", "root");
            PreparedStatement ps = con.prepareStatement(query);
        ) {
            ps.setString(1, admin_email);
            ps.setString(2, admin_password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String adminName = rs.getString("admin_name");

                HttpSession session = req.getSession();
                session.setAttribute("admin_id", admin_email);
                session.setAttribute("admin_name", adminName);

                res.sendRedirect("admindashboard.jsp");
            } else {
                res.sendRedirect("adminlogin.jsp?error=Invalid email or password.");
            }

        } catch (SQLException se) {
            res.sendRedirect("adminlogin.jsp?error=Database error: " + se.getMessage());
        } catch (Exception e) {
            res.sendRedirect("adminlogin.jsp?error=Unexpected error occurred.");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        doPost(req, res);
    }
}