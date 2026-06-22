package com.example.movie_booking;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/admin/editBooking")
public class EditBookingServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get booking details from parameters
        String id = request.getParameter("id");
        String movie = request.getParameter("movie");
        String date = request.getParameter("date");
        String screen = request.getParameter("screen");
        String time = request.getParameter("time");

        // Set attributes for the edit form
        request.setAttribute("bookingId", id);
        request.setAttribute("movieTitle", movie);
        request.setAttribute("screeningDate", date);
        request.setAttribute("screen", screen);
        request.setAttribute("showTime", time);

        // Forward to edit booking page
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/edit_booking.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get updated booking details from form
        String id = request.getParameter("id");
        String movieTitle = request.getParameter("movieTitle");
        String selectedDate = request.getParameter("selectedDate");
        String selectedScreen = request.getParameter("selectedScreen");
        String selectedTime = request.getParameter("selectedTime");

        // Here you would update the booking in your data store
        // For file-based storage:
        String filePath = getServletContext().getRealPath("/WEB-INF/bookings.txt");
        java.util.List<String> bookings = java.nio.file.Files.readAllLines(java.nio.file.Paths.get(filePath));

        if (Integer.parseInt(id) > 0 && Integer.parseInt(id) <= bookings.size()) {
            String updatedBooking = movieTitle + "|" + selectedDate + "|" + selectedScreen + "|" + selectedTime;
            bookings.set(Integer.parseInt(id) - 1, updatedBooking);

            // Write back to file
            java.nio.file.Files.write(java.nio.file.Paths.get(filePath), bookings);
        }

        // Redirect back to bookings list
        response.sendRedirect(request.getContextPath() + "/admin/movie_bookings.jsp");
    }
}