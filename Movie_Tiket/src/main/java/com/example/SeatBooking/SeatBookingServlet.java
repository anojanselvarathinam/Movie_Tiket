package com.example.SeatBooking;

import java.io.*;
import java.util.*;

import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/SeatBookingServlet")
public class SeatBookingServlet extends HttpServlet {
    private static final String FILE_PATH = "/WEB-INF/seats.txt";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String movieTitle = request.getParameter("movieTitle");
        String selectedSeats = request.getParameter("seats");

        if (movieTitle == null || selectedSeats == null || movieTitle.trim().isEmpty() || selectedSeats.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid seat selection.");
            return;
        }

        String filePath = getServletContext().getRealPath(FILE_PATH);
        File file = new File(filePath);
        Map<String, List<String>> seatData = new HashMap<>();

        // Read existing seat bookings
        if (file.exists()) {
            try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    String[] data = line.split("\\|");
                    if (data.length == 2) {
                        seatData.put(data[0], new ArrayList<>(Arrays.asList(data[1].split(","))));
                    }
                }
            }
        }

        // Validate and check seat availability
        List<String> bookedSeats = seatData.getOrDefault(movieTitle, new ArrayList<>());
        List<String> newSeats = Arrays.asList(selectedSeats.split(","));
        for (String seat : newSeats) {
            if (bookedSeats.contains(seat)) {
                response.sendError(HttpServletResponse.SC_CONFLICT, "Seat " + seat + " is already booked.");
                return;
            }
        }

        // Add new bookings
        bookedSeats.addAll(newSeats);
        seatData.put(movieTitle, bookedSeats);

        // Write updated bookings
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, false))) {
            for (Map.Entry<String, List<String>> entry : seatData.entrySet()) {
                writer.write(entry.getKey() + "|" + String.join(",", entry.getValue()));
                writer.newLine();
            }
        }

        response.setStatus(HttpServletResponse.SC_OK);
    }

    // To fetch the available seats and send back the status (available, selected, or sold)
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String movieTitle = request.getParameter("movieTitle");

        String filePath = getServletContext().getRealPath(FILE_PATH);
        File file = new File(filePath);
        Map<String, List<String>> seatData = new HashMap<>();

        // Read existing seat bookings
        if (file.exists()) {
            try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    String[] data = line.split("\\|");
                    if (data.length == 2) {
                        seatData.put(data[0], new ArrayList<>(Arrays.asList(data[1].split(","))));
                    }
                }
            }
        }

        // Get the booked seats for the requested movie
        List<String> bookedSeats = seatData.getOrDefault(movieTitle, new ArrayList<>());
        // Send back the available, selected, and booked seat status as JSON
        Map<String, String> seatStatus = new HashMap<>();
        for (int i = 1; i <= 10; i++) {
            for (int j = 1; j <= 10; j++) {
                String seat = i + "_" + j;
                if (bookedSeats.contains(seat)) {
                    seatStatus.put(seat, "unavailable");
                } else {
                    seatStatus.put(seat, "available");
                }
            }
        }

        response.setContentType("application/json");
        response.getWriter().write(new Gson().toJson(seatStatus));
    }
}
