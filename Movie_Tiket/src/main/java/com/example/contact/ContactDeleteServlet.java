package com.example.contact;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.nio.file.*;
import java.util.*;

@WebServlet("/admin/deleteContact")
public class ContactDeleteServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/contacts.txt");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");

        try {
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));
            List<String> updatedLines = new ArrayList<>();

            for (String line : lines) {
                if (!line.startsWith(id + ",")) {
                    updatedLines.add(line);
                }
            }

            Files.write(Paths.get(FILE_PATH), updatedLines);
            response.sendRedirect("../admin/contacts.jsp?success=Contact+deleted+successfully");
        } catch (IOException e) {
            e.printStackTrace();
            response.sendRedirect("../admin/contacts.jsp?error=Failed+to+delete+contact");
        }
    }
}