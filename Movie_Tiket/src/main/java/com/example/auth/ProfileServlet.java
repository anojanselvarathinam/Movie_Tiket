package com.example.auth;

import java.io.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private String getFilePath(HttpServletRequest request) {
        return request.getServletContext().getRealPath("/WEB-INF/users.txt");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("signin.jsp?error=Please+login+first");
            return;
        }

        String loggedInEmail = (String) session.getAttribute("email");
        List<String[]> users = new ArrayList<>();
        String[] matchedUser = null;

        try (BufferedReader br = new BufferedReader(new FileReader(getFilePath(request)))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length >= 4) {
                    String email = parts[2].trim();
                    if (email.equalsIgnoreCase(loggedInEmail)) {
                        matchedUser = parts;
                        break;
                    }
                }
            }
        }

        if (matchedUser != null) {
            request.setAttribute("username", matchedUser[0].trim());
            request.setAttribute("email", matchedUser[2].trim());
            request.setAttribute("phone", matchedUser[3].trim());
        } else {
            response.sendRedirect("signin.jsp?error=User+not+found");
            return;
        }

        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}
