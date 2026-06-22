package com.example.movie_booking.admin;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/admin/viewBooking")
public class ViewBookingServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get booking details from parameters
        String id = request.getParameter("id");
        String movie = request.getParameter("movie");
        String date = request.getParameter("date");
        String screen = request.getParameter("screen");
        String time = request.getParameter("time");

        // Set attributes for the view page
        request.setAttribute("bookingId", id);
        request.setAttribute("movieTitle", movie);
        request.setAttribute("screeningDate", date);
        request.setAttribute("screen", screen);
        request.setAttribute("showTime", time);

        // Forward to view booking page
        RequestDispatcher dispatcher = request.getRequestDispatcher("/admin/view_booking.jsp");
        dispatcher.forward(request, response);
    }
}