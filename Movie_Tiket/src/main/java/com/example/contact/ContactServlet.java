package com.example.contact;

import java.io.*;
import java.nio.file.*;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/contact")
public class ContactServlet extends HttpServlet {
    private String FILE_PATH;
    private static final String FILE_HEADER = "id,fname,lname,email,Subject,message";

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/contacts.txt");
        File file = new File(FILE_PATH);

        try {
            file.getParentFile().mkdirs();
            if (!file.exists()) {
                boolean created = file.createNewFile();
                if (created) {
                    try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH))) {
                        writer.write(FILE_HEADER);
                        writer.newLine();
                    }
                }
            }
            if (!file.canWrite()) {
                throw new ServletException("No write permissions for contacts.txt");
            }
        } catch (IOException e) {
            throw new ServletException("Error creating contacts.txt", e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fname = request.getParameter("fname");
        String lname = request.getParameter("lname");
        String Subject = request.getParameter("Subject");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        if (fname == null || lname == null || email == null || message == null ||
                fname.trim().isEmpty() || email.trim().isEmpty() || message.trim().isEmpty()) {
            response.sendRedirect("contact_us.jsp?error=Required+fields+missing");
            return;
        }

        fname = fname.trim();
        lname = lname.trim();
        email = email.trim();
        message = message.trim();
        Subject = Subject == null ? "" : Subject.trim();

        try {
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));
            int nextId = 1;
            if (lines.size() > 1) {
                String lastLine = lines.get(lines.size() - 1);
                String[] lastParts = lastLine.split(",");
                if (lastParts.length > 0) {
                    try {
                        nextId = Integer.parseInt(lastParts[0]) + 1;
                    } catch (NumberFormatException e) {
                        nextId = lines.size();
                    }
                }
            }

            try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, true))) {
                String contactEntry = String.join(",",
                        String.valueOf(nextId),
                        fname,
                        lname,
                        email,
                        Subject,
                        message.replace(",", ";")
                );
                writer.write(contactEntry);
                writer.newLine();
            }

            response.sendRedirect("contact_us.jsp?success=Thank+you+for+contacting+us");
        } catch (IOException e) {
            e.printStackTrace();
            response.sendRedirect("contact_us.jsp?error=Failed+to+submit+your+message");
        }
    }
}
