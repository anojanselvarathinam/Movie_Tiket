package com.example.auth;

import com.example.auth.User;
import java.io.*;
import java.nio.file.*;
import java.util.ArrayList;
import java.util.List;

public class UserDao {
    private final String FILE_PATH;

    public UserDao(String filePath) {
        this.FILE_PATH = filePath;
        initializeFile();
    }

    private void initializeFile() {
        File file = new File(FILE_PATH);
        try {
            file.getParentFile().mkdirs();
            if (!file.exists()) {
                file.createNewFile();
            }
            if (!file.canWrite()) {
                throw new RuntimeException("No write permissions for users file");
            }
        } catch (IOException e) {
            throw new RuntimeException("Error initializing users file", e);
        }
    }

    public void saveUser(User user) throws IOException {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, true))) {
            writer.write(String.join(",",
                    user.getUsername(),
                    user.getPassword(),
                    user.getEmail(),
                    user.getPhoneNumber()));
            writer.newLine();
        }
    }

    public User findByUsername(String username) throws IOException {
        List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));
        for (String line : lines) {
            if (line.isEmpty()) continue;

            String[] parts = line.split(",");
            if (parts.length >= 1 && parts[0].equalsIgnoreCase(username)) {
                return new User(
                        parts[0],
                        parts.length > 1 ? parts[1] : "",
                        parts.length > 2 ? parts[2] : "",
                        parts.length > 3 ? parts[3] : "");
            }
        }
        return null;
    }

    public List<User> findAll() throws IOException {
        List<User> users = new ArrayList<>();
        List<String> lines = Files.readAllLines(Paths.get(FILE_PATH));

        for (String line : lines) {
            if (line.isEmpty()) continue;

            String[] parts = line.split(",");
            users.add(new User(
                    parts[0],
                    parts.length > 1 ? parts[1] : "",
                    parts.length > 2 ? parts[2] : "",
                    parts.length > 3 ? parts[3] : ""));
        }
        return users;
    }
}