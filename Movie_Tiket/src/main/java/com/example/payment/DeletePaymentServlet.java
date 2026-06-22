package com.example.payment;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin/DeletePaymentServlet")
public class DeletePaymentServlet extends HttpServlet {
    private String FILE_PATH;

    @Override
    public void init() throws ServletException {
        FILE_PATH = getServletContext().getRealPath("/WEB-INF/payments.txt");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Payment ID is required");
            return;
        }

        try {
            int idToDelete = Integer.parseInt(idParam);
            List<String> lines = Files.readAllLines(Paths.get(FILE_PATH), StandardCharsets.UTF_8);
            List<String> updatedLines = new ArrayList<>();
            int currentId = 1;
            boolean found = false;

            for (String line : lines) {
                if (line.trim().isEmpty()) continue;

                // Only keep lines that don't match the ID to delete
                if (currentId != idToDelete) {
                    updatedLines.add(line);
                } else {
                    found = true;
                    // Extract filename if this is a direct deposit payment
                    if (line.startsWith("Direct Deposit|")) {
                        String[] parts = line.split("\\|");
                        if (parts.length >= 3) {
                            String slipFilename = parts[2].replace("Slip: ", "");
                            deleteSlipFile(slipFilename);
                        }
                    }
                }
                currentId++;
            }

            if (!found) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Payment not found");
                return;
            }

            // Write the updated file
            Files.write(Paths.get(FILE_PATH), updatedLines, StandardCharsets.UTF_8);
            response.setStatus(HttpServletResponse.SC_OK);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid payment ID");
        } catch (IOException e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error processing request");
        }
    }

    private void deleteSlipFile(String filename) {
        if (filename == null || filename.isEmpty()) return;

        try {
            String uploadDir = getServletContext().getRealPath("/WEB-INF/uploads/");
            Path filePath = Paths.get(uploadDir, filename);
            if (Files.exists(filePath)) {
                Files.delete(filePath);
            }
        } catch (IOException e) {
            // Log the error but don't fail the entire operation
            e.printStackTrace();
        }
    }
}