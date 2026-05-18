package ui;

import javax.swing.*;
import java.awt.*;
import java.io.IOException;
import java.nio.file.*;
import java.util.ArrayList;
import java.util.List;

public class DeleteAccountFrame extends JFrame {

    private final String currentUsername;
    private final String usersFilePath;
    private final JFrame parentFrame;

    private JLabel usernameLabel;
    private JPasswordField passwordField;
    private JButton deleteButton;
    private JButton cancelButton;

    public DeleteAccountFrame(String currentUsername, String usersFilePath, JFrame parentFrame) {
        this.currentUsername = currentUsername;
        this.usersFilePath = usersFilePath;
        this.parentFrame = parentFrame;

        setTitle("Brisanje korisničkog naloga");
        setSize(400, 220);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);

        initComponents();
        addListeners();
    }

    private void initComponents() {
        JPanel mainPanel = new JPanel(new GridLayout(4, 2, 10, 10));
        mainPanel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        usernameLabel = new JLabel("Korisničko ime: " + currentUsername);
        passwordField = new JPasswordField();

        deleteButton = new JButton("Obriši nalog");
        cancelButton = new JButton("Otkaži");

        mainPanel.add(usernameLabel);
        mainPanel.add(new JLabel(""));

        mainPanel.add(new JLabel("Unesite lozinku:"));
        mainPanel.add(passwordField);

        mainPanel.add(cancelButton);
        mainPanel.add(deleteButton);

        add(mainPanel);
    }

    private void addListeners() {
        cancelButton.addActionListener(e -> dispose());

        deleteButton.addActionListener(e -> deleteAccount());
    }

    private void deleteAccount() {
        String enteredPassword = new String(passwordField.getPassword()).trim();

        if (enteredPassword.isEmpty()) {
            JOptionPane.showMessageDialog(
                    this,
                    "Morate uneti lozinku.",
                    "Greška",
                    JOptionPane.ERROR_MESSAGE
            );
            return;
        }

        int confirm = JOptionPane.showConfirmDialog(
                this,
                "Da li ste sigurni da želite da obrišete nalog?",
                "Potvrda brisanja",
                JOptionPane.YES_NO_OPTION
        );

        if (confirm != JOptionPane.YES_OPTION) {
            return;
        }

        try {
            Path path = Paths.get(usersFilePath);

            if (!Files.exists(path)) {
                JOptionPane.showMessageDialog(
                        this,
                        "Fajl sa korisnicima ne postoji.",
                        "Greška",
                        JOptionPane.ERROR_MESSAGE
                );
                return;
            }

            List<String> lines = Files.readAllLines(path);
            List<String> updatedLines = new ArrayList<>();

            boolean userFound = false;
            boolean passwordCorrect = false;

            for (String line : lines) {
                String[] parts = line.split(":");

                if (parts.length < 2) {
                    updatedLines.add(line);
                    continue;
                }

                String username = parts[0].trim();
                String password = parts[1].trim();

                if (username.equals(currentUsername)) {
                    userFound = true;

                    if (password.equals(enteredPassword)) {
                        passwordCorrect = true;
                        continue; // ne dodajemo ovaj red, time brišemo nalog
                    } else {
                        updatedLines.add(line);
                    }
                } else {
                    updatedLines.add(line);
                }
            }

            if (!userFound) {
                JOptionPane.showMessageDialog(
                        this,
                        "Korisnik nije pronađen.",
                        "Greška",
                        JOptionPane.ERROR_MESSAGE
                );
                return;
            }

            if (!passwordCorrect) {
                JOptionPane.showMessageDialog(
                        this,
                        "Lozinka nije ispravna.",
                        "Greška",
                        JOptionPane.ERROR_MESSAGE
                );
                return;
            }

            Files.write(path, updatedLines);

            JOptionPane.showMessageDialog(
                    this,
                    "Nalog je uspešno obrisan.",
                    "Uspeh",
                    JOptionPane.INFORMATION_MESSAGE
            );

            dispose();

            if (parentFrame != null) {
                parentFrame.dispose();
            }

            new LoginFrame().setVisible(true);

        } catch (IOException ex) {
            JOptionPane.showMessageDialog(
                    this,
                    "Greška pri radu sa fajlom: " + ex.getMessage(),
                    "Greška",
                    JOptionPane.ERROR_MESSAGE
            );
        }
    }
}