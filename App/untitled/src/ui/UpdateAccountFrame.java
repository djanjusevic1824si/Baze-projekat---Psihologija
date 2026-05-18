package ui;

import javax.swing.*;
import java.awt.*;
import java.io.IOException;
import java.nio.file.*;
import java.util.ArrayList;
import java.util.List;

public class UpdateAccountFrame extends JFrame {

    private final String currentUsername;
    private final String usersFilePath;
    private final LaboratorijaFrame parentFrame;

    private JLabel usernameLabel;
    private JPasswordField oldPasswordField;
    private JTextField newUsernameField;
    private JPasswordField newPasswordField;
    private JButton updateButton;
    private JButton cancelButton;


    public UpdateAccountFrame(String currentUsername, String usersFilePath, LaboratorijaFrame parentFrame) {
        this.currentUsername = currentUsername;
        this.usersFilePath = usersFilePath;
        this.parentFrame = parentFrame;

        setTitle("Ažuriranje korisničkog naloga");
        setSize(400, 260);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);

        initComponents();
        addListeners();
    }

    private void initComponents() {
        JPanel mainPanel = new JPanel(new GridLayout(6, 2, 10, 10));
        mainPanel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        usernameLabel = new JLabel("Korisničko ime: " + currentUsername);

        oldPasswordField = new JPasswordField();
        newUsernameField = new JTextField();
        newPasswordField = new JPasswordField();

        updateButton = new JButton("Ažuriraj nalog");
        cancelButton = new JButton("Otkaži");

        mainPanel.add(usernameLabel);
        mainPanel.add(new JLabel(""));

        mainPanel.add(new JLabel("Stara lozinka:"));
        mainPanel.add(oldPasswordField);

        mainPanel.add(new JLabel("Novo korisničko ime:"));
        mainPanel.add(newUsernameField);

        mainPanel.add(new JLabel("Nova lozinka:"));
        mainPanel.add(newPasswordField);

        mainPanel.add(cancelButton);
        mainPanel.add(updateButton);

        add(mainPanel);
    }

    private void addListeners() {
        updateButton.addActionListener(e -> updateAccount());
        cancelButton.addActionListener(e -> dispose());
    }

    private void updateAccount() {
        String oldPassword = new String(oldPasswordField.getPassword()).trim();
        String newUsername = newUsernameField.getText().trim();
        String newPassword = new String(newPasswordField.getPassword()).trim();

        if (oldPassword.isEmpty() || newUsername.isEmpty() || newPassword.isEmpty()) {
            JOptionPane.showMessageDialog(
                    this,
                    "Sva polja moraju biti popunjena.",
                    "Greška",
                    JOptionPane.ERROR_MESSAGE
            );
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
            boolean usernameAlreadyExists = false;

            for (String line : lines) {
                String[] parts = line.split(":");

                if (parts.length < 2) {
                    continue;
                }

                String username = parts[0].trim();

                if (!username.equals(currentUsername) && username.equals(newUsername)) {
                    usernameAlreadyExists = true;
                    break;
                }
            }

            if (usernameAlreadyExists) {
                JOptionPane.showMessageDialog(
                        this,
                        "Novo korisničko ime već postoji.",
                        "Greška",
                        JOptionPane.ERROR_MESSAGE
                );
                return;
            }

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

                    if (password.equals(oldPassword)) {
                        passwordCorrect = true;
                        updatedLines.add(newUsername + ":" + newPassword);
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
                        "Stara lozinka nije ispravna.",
                        "Greška",
                        JOptionPane.ERROR_MESSAGE
                );
                return;
            }

            Files.write(path, updatedLines);
            if (parentFrame != null) {
                parentFrame.setCurrentUsername(newUsername);
            }

            JOptionPane.showMessageDialog(
                    this,
                    "Korisnički nalog je uspešno ažuriran.",
                    "Uspeh",
                    JOptionPane.INFORMATION_MESSAGE
            );

            dispose();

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