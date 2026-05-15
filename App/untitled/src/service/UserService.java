package service;

import java.io.*;

public class UserService {
    public boolean login(String username, String password) {
        try (BufferedReader reader = new BufferedReader(new FileReader("users.txt"))) {
            String line;

            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(":");

                if (parts.length != 2) {
                    continue;
                }

                String user = parts[0];
                String pass = parts[1];

                if (user.equals(username) && pass.equals(password)) {
                    return true;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean userExists(String username) {
        try(BufferedReader reader = new BufferedReader(new FileReader("users.txt"))) {
            String line;

            while((line = reader.readLine()) != null) {
                String[] parts = line.split(":");

                if(parts[0].equals(username)){
                    return true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean register(String username, String password) {
        if (userExists(username)) {
            return false;
        }

        System.out.println(new File("users.txt").getAbsolutePath());

        try(BufferedWriter writer = new BufferedWriter(new FileWriter("users.txt", true))) {
            writer.write(username + ":" + password);
            writer.newLine();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
