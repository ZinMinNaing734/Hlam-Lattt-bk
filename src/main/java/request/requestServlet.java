package request;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.io.InputStream;
import java.sql.*;
import java.io.*;


@MultipartConfig
@WebServlet("/RequestCreate")
public class requestServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Validate session
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            resp.sendRedirect("userlogin.jsp");
            return;
        }

        int userId = (int) session.getAttribute("user_id");

        // Extract parameters
        String address = req.getParameter("request_address");
        String place = req.getParameter("request_place");
        String category = req.getParameter("categories");
        String description = req.getParameter("description");
        String amountStr = req.getParameter("request_amount");
        String deadline = req.getParameter("dead_line");

        // Validate and convert amount
        int amount;
        try {
            amount = Integer.parseInt(amountStr);
            if (amount <= 0) throw new NumberFormatException();
        } catch (NumberFormatException ex) {
            req.setAttribute("error", "Invalid amount. Please enter a positive number.");
            req.getRequestDispatcher("mainpage.jsp").forward(req, resp);
            return;
        }
        // Handle image upload
        Part imagePart = req.getPart("request_image");
        InputStream imageStream = (imagePart != null) ? imagePart.getInputStream() : null;

        // Insert into database
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/donation", "root", "root");
                 PreparedStatement ps = conn.prepareStatement(
                     "INSERT INTO request (user_id, request_address, request_place, request_image, categories, description, request_amount, dead_line, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'PENDING')")
            ) {
                ps.setInt(1, userId);
                ps.setString(2, address);
                ps.setString(3, place);
                ps.setBlob(4, imageStream);
                ps.setString(5, category);
                ps.setString(6, description);
                ps.setInt(7, amount);
                ps.setString(8, deadline);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    req.setAttribute("success", "Request submitted successfully.");
                    req.getRequestDispatcher("requestpending.html").forward(req, resp);
                } else {
                    req.setAttribute("error", "Failed to submit request.");
                }
                req.getRequestDispatcher("mainpage.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "An error occurred while processing your request.");
            req.getRequestDispatcher("mainpage.jsp").forward(req, resp);
        }
    }
}