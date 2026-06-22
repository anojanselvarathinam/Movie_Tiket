package com.example.SeatBooking;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.util.*;
import java.util.concurrent.locks.ReentrantLock;

@WebServlet("/admin/AdminManagementServlet")
public class AdminManagementServlet extends HttpServlet {
    private static final String FILE_PATH = System.getProperty("java.io.tmpdir") + File.separator + "seats.txt";
    private static final ReentrantLock fileLock = new ReentrantLock();
    private static final String DATA_SEPARATOR = "\\|";
    private static final String SEAT_SEPARATOR = ",";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check admin authentication
        HttpSession session = request.getSession();
        Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");

        if (isAdmin == null || !isAdmin) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Admin access required");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("viewAll".equals(action)) {
                viewAllBookings(response);
            } else if ("viewMovie".equals(action)) {
                String movieTitle = request.getParameter("movieTitle");
                if (movieTitle == null || movieTitle.trim().isEmpty()) {
                    sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST,
                            "Movie title parameter is required");
                    return;
                }
                viewMovieBookings(response, movieTitle);
            } else if ("getSeats".equals(action)) {
                String movieTitle = request.getParameter("movieTitle");
                if (movieTitle == null || movieTitle.trim().isEmpty()) {
                    sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST,
                            "Movie title parameter is required");
                    return;
                }
                getMovieSeats(response, movieTitle);
            } else {
                // Default action - return all bookings
                viewAllBookings(response);
            }
        } catch (Exception e) {
            log("Error in admin management", e);
            sendErrorResponse(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Error processing request: " + e.getMessage());
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check admin authentication
        HttpSession session = request.getSession();
        Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");

        if (isAdmin == null || !isAdmin) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Admin access required");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("cancelBooking".equals(action)) {
                String movieTitle = request.getParameter("movieTitle");
                String seatsToCancel = request.getParameter("seats");

                if (movieTitle == null || movieTitle.trim().isEmpty() ||
                        seatsToCancel == null || seatsToCancel.trim().isEmpty()) {
                    sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST,
                            "Both movieTitle and seats parameters are required");
                    return;
                }

                cancelSeats(movieTitle, seatsToCancel);
                response.setStatus(HttpServletResponse.SC_OK);
                response.getWriter().write("Seats cancelled successfully");

            } else if ("clearAll".equals(action)) {
                clearAllBookings();
                response.setStatus(HttpServletResponse.SC_OK);
                response.getWriter().write("All bookings cleared successfully");

            } else if ("updateSeats".equals(action)) {
                String movieTitle = request.getParameter("movieTitle");
                String seats = request.getParameter("seats");

                if (movieTitle == null || movieTitle.trim().isEmpty()) {
                    sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST,
                            "Movie title parameter is required");
                    return;
                }

                updateSeatConfiguration(movieTitle, seats);
                response.setStatus(HttpServletResponse.SC_OK);
                response.getWriter().write("Seat configuration updated successfully");

            } else {
                sendErrorResponse(response, HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action specified");
            }
        } catch (Exception e) {
            log("Error in admin management", e);
            sendErrorResponse(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Error processing request: " + e.getMessage());
        }
    }

    private void viewAllBookings(HttpServletResponse response) throws IOException {
        fileLock.lock();
        try {
            Map<String, Set<String>> bookings = readAllBookings();
            response.setContentType("application/json");
            response.getWriter().write(convertToJson(bookings));
        } finally {
            fileLock.unlock();
        }
    }

    private void viewMovieBookings(HttpServletResponse response, String movieTitle) throws IOException {
        fileLock.lock();
        try {
            Map<String, Set<String>> bookings = readAllBookings();
            Set<String> movieSeats = bookings.getOrDefault(movieTitle, new HashSet<>());

            Map<String, Set<String>> result = new HashMap<>();
            result.put(movieTitle, movieSeats);

            response.setContentType("application/json");
            response.getWriter().write(convertToJson(result));
        } finally {
            fileLock.unlock();
        }
    }

    private void getMovieSeats(HttpServletResponse response, String movieTitle) throws IOException {
        fileLock.lock();
        try {
            Map<String, Set<String>> bookings = readAllBookings();
            Set<String> movieSeats = bookings.getOrDefault(movieTitle, new HashSet<>());

            response.setContentType("application/json");
            response.getWriter().write(toJsonArray(movieSeats));
        } finally {
            fileLock.unlock();
        }
    }

    private void cancelSeats(String movieTitle, String seatsToCancel) throws IOException {
        fileLock.lock();
        try {
            File file = new File(FILE_PATH);
            Map<String, Set<String>> seatData = readExistingData(file);
            Set<String> movieSeats = seatData.get(movieTitle);

            if (movieSeats == null) {
                throw new IOException("No bookings exist for movie: " + movieTitle);
            }

            List<String> seats = Arrays.asList(seatsToCancel.split(SEAT_SEPARATOR));
            for (String seat : seats) {
                if (!movieSeats.contains(seat)) {
                    throw new IOException("Seat " + seat + " is not booked for this movie");
                }
            }

            movieSeats.removeAll(seats);

            if (movieSeats.isEmpty()) {
                seatData.remove(movieTitle);
            }

            writeDataToFile(file, seatData);
        } finally {
            fileLock.unlock();
        }
    }

    private void clearAllBookings() throws IOException {
        fileLock.lock();
        try {
            File file = new File(FILE_PATH);
            if (file.exists()) {
                file.delete();
                file.createNewFile();
            }
        } finally {
            fileLock.unlock();
        }
    }

    private void updateSeatConfiguration(String movieTitle, String seats) throws IOException {
        fileLock.lock();
        try {
            File file = new File(FILE_PATH);
            Map<String, Set<String>> seatData = readExistingData(file);

            if (seats == null || seats.trim().isEmpty()) {
                seatData.remove(movieTitle);
            } else {
                Set<String> seatSet = new HashSet<>(Arrays.asList(seats.split(SEAT_SEPARATOR)));
                seatData.put(movieTitle, seatSet);
            }

            writeDataToFile(file, seatData);
        } finally {
            fileLock.unlock();
        }
    }

    private Map<String, Set<String>> readAllBookings() throws IOException {
        File file = new File(FILE_PATH);
        return readExistingData(file);
    }

    private Map<String, Set<String>> readExistingData(File file) throws IOException {
        Map<String, Set<String>> seatData = new HashMap<>();
        if (file.exists()) {
            try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    String[] data = line.split(DATA_SEPARATOR);
                    if (data.length == 2) {
                        seatData.put(data[0], new HashSet<>(Arrays.asList(data[1].split(SEAT_SEPARATOR))));
                    }
                }
            }
        }
        return seatData;
    }

    private boolean writeDataToFile(File file, Map<String, Set<String>> seatData) throws IOException {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, false))) {
            for (Map.Entry<String, Set<String>> entry : seatData.entrySet()) {
                writer.write(entry.getKey() + "|" + String.join(SEAT_SEPARATOR, entry.getValue()));
                writer.newLine();
            }
            return true;
        }
    }

    private String convertToJson(Map<String, Set<String>> bookings) {
        StringBuilder json = new StringBuilder("{");
        boolean firstMovie = true;

        for (Map.Entry<String, Set<String>> entry : bookings.entrySet()) {
            if (!firstMovie) {
                json.append(",");
            }
            firstMovie = false;

            json.append("\"").append(entry.getKey()).append("\": [");

            boolean firstSeat = true;
            for (String seat : entry.getValue()) {
                if (!firstSeat) {
                    json.append(",");
                }
                firstSeat = false;
                json.append("\"").append(seat).append("\"");
            }

            json.append("]");
        }

        json.append("}");
        return json.toString();
    }

    private String toJsonArray(Set<String> seats) {
        StringBuilder sb = new StringBuilder("[");
        Iterator<String> it = seats.iterator();
        while (it.hasNext()) {
            sb.append("\"").append(it.next()).append("\"");
            if (it.hasNext()) sb.append(",");
        }
        sb.append("]");
        return sb.toString();
    }

    private void sendErrorResponse(HttpServletResponse response, int statusCode, String message)
            throws IOException {
        response.setStatus(statusCode);
        response.setContentType("text/plain");
        response.getWriter().write(message);
    }
}