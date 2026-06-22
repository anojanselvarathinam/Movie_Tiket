package com.example.contact;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.nio.file.*;
import java.util.*;

@WebServlet("/admin/viewContact")
public class ContactViewServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/contacts.txt");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");

        try {
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));
            for (String line : lines) {
                if (line.startsWith(id + ",")) {
                    String[] parts = line.split(",");
                    if (parts.length >= 6) {
                        request.setAttribute("contactId", parts[0]);
                        request.setAttribute("firstName", parts[1]);
                        request.setAttribute("lastName", parts[2]);
                        request.setAttribute("email", parts[3]);
                        request.setAttribute("subject", parts[4]);
                        request.setAttribute("message", parts[5].replace(";", ","));
                        break;
                    }
                }
            }

            RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/view_contact.jsp");
            dispatcher.forward(request, response);
        } catch (IOException e) {
            e.printStackTrace();
            response.sendRedirect("../admin/contacts.jsp?error=Failed+to+load+contact");
        }
    }
}