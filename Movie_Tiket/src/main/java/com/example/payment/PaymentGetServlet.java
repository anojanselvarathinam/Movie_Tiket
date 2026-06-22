package com.example.payment;

import java.io.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin/payment")
public class PaymentGetServlet extends HttpServlet {
    private final String FILE_PATH = getServletContext().getRealPath("/WEB-INF/payments.txt"); // Update your path

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<String[]> payment = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(FILE_PATH))) {
            String line;
            while ((line = br.readLine()) != null) {
                payment.add(line.split(",")); // Assuming CSV format: ID, Name, Email
            }
        }

        request.setAttribute("payment", payment);
        request.getRequestDispatcher("admin/payment.jsp").forward(request, response);
    }
}
