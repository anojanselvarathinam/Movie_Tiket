package com.example.movie_booking;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/deleteBooking")
public class DeleteBookingServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get booking ID to delete
        int idToDelete = Integer.parseInt(request.getParameter("id"));

        // Get file path
        String filePath = getServletContext().getRealPath("/WEB-INF/bookings.txt");

        // Read all bookings
        List<String> bookings = new ArrayList<>();
        try {
            bookings = Files.readAllLines(Paths.get(filePath));
        } catch (IOException e) {
            e.printStackTrace();
        }

        // Remove the booking with the specified ID (index is id-1)
        if (idToDelete > 0 && idToDelete <= bookings.size()) {
            bookings.remove(idToDelete - 1);

            // Write the remaining bookings back to the file
            try {
                Files.write(Paths.get(filePath), bookings);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        // Redirect back to bookings page
        response.sendRedirect(request.getContextPath() + "/admin/movie_bookings.jsp");
    }
}